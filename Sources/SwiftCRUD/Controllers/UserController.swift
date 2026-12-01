import Vapor

struct UserForm: Content {
    var name: String
    var age: Int
}

struct UserController {
    func index(_ request: Request) async throws -> View {
        let users = try await service(for: request).all()
        let context = UserListContext(
            title: "Users",
            users: users.map {
                UserRowContext(id: $0.id ?? 0, name: $0.name, age: $0.age)
            }
        )
        return try await request.view.render("users/index", context)
    }

    func createForm(_ request: Request) async throws -> View {
        let context = UserFormContext(
            title: "Add User",
            heading: "Add User",
            action: "/users",
            name: "",
            age: 0
        )
        return try await request.view.render("users/form", context)
    }

    func create(_ request: Request) async throws -> Response {
        let form = try request.content.decode(UserForm.self)
        try validate(form)
        try await service(for: request).create(name: form.name, age: form.age)
        return request.redirect(to: "/")
    }

    func editForm(_ request: Request) async throws -> View {
        guard let id = request.parameters.get("id", as: Int.self),
              let user = try await service(for: request).find(id: id) else {
            throw Abort(.notFound)
        }

        let context = UserFormContext(
            title: "Edit User",
            heading: "Edit User",
            action: "/users/\(id)",
            name: user.name,
            age: user.age
        )
        return try await request.view.render("users/form", context)
    }

    func update(_ request: Request) async throws -> Response {
        guard let id = request.parameters.get("id", as: Int.self),
              let user = try await service(for: request).find(id: id) else {
            throw Abort(.notFound)
        }

        let form = try request.content.decode(UserForm.self)
        try validate(form)
        try await service(for: request).update(user, name: form.name, age: form.age)
        return request.redirect(to: "/")
    }

    func delete(_ request: Request) async throws -> Response {
        guard let id = request.parameters.get("id", as: Int.self),
              let user = try await service(for: request).find(id: id) else {
            throw Abort(.notFound)
        }

        try await service(for: request).delete(user)
        return request.redirect(to: "/")
    }

    private func service(for request: Request) -> UserService {
        UserService(repository: UserRepository(database: request.db))
    }

    private func validate(_ form: UserForm) throws {
        guard !form.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw Abort(.badRequest, reason: "Name is required.")
        }

        guard form.age >= 0 else {
            throw Abort(.badRequest, reason: "Age must be zero or greater.")
        }
    }
}
