import Fluent

struct UserRepository {
    let database: Database

    func all() async throws -> [User] {
        try await User.query(on: database)
            .sort(\.$id, .ascending)
            .all()
    }

    func find(id: Int) async throws -> User? {
        try await User.find(id, on: database)
    }

    func create(name: String, age: Int) async throws {
        let user = User(name: name, age: age)
        try await user.save(on: database)
    }

    func update(_ user: User, name: String, age: Int) async throws {
        user.name = name
        user.age = age
        try await user.save(on: database)
    }

    func delete(_ user: User) async throws {
        try await user.delete(on: database)
    }
}
