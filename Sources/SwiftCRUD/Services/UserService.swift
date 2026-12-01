import Fluent

struct UserService {
    let repository: UserRepository

    func all() async throws -> [User] {
        try await repository.all()
    }

    func find(id: Int) async throws -> User? {
        try await repository.find(id: id)
    }

    func create(name: String, age: Int) async throws {
        try await repository.create(name: name, age: age)
    }

    func update(_ user: User, name: String, age: Int) async throws {
        try await repository.update(user, name: name, age: age)
    }

    func delete(_ user: User) async throws {
        try await repository.delete(user)
    }
}
