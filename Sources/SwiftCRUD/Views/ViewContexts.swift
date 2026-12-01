struct UserListContext: Encodable {
    let title: String
    let users: [UserRowContext]
}

struct UserRowContext: Encodable {
    let id: Int
    let name: String
    let age: Int
}

struct UserFormContext: Encodable {
    let title: String
    let heading: String
    let action: String
    let name: String
    let age: Int
}
