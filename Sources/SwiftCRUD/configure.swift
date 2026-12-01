import Fluent
import FluentMySQLDriver
import Leaf
import Vapor

func configure(_ app: Application) async throws {
    let host = Environment.get("SERVER_HOST") ?? "127.0.0.1"
    let port = Int(Environment.get("SERVER_PORT") ?? "3000") ?? 3000

    let databaseHost = Environment.get("DB_HOST") ?? "127.0.0.1"
    let databasePort = Int(Environment.get("DB_PORT") ?? "3306") ?? 3306
    let databaseUser = Environment.get("DB_USER") ?? "root"
    let databasePassword = Environment.get("DB_PASSWORD") ?? ""
    let databaseName = Environment.get("DB_NAME") ?? "youtuber"

    app.http.server.configuration.hostname = host
    app.http.server.configuration.port = port

    app.views.use(.leaf)

    // Local MySQL often uses a self-signed certificate. Keep the connection
    // encrypted but skip certificate verification for development.
    var tlsConfiguration = TLSConfiguration.makeClientConfiguration()
    tlsConfiguration.certificateVerification = .none

    app.databases.use(
        .mysql(
            hostname: databaseHost,
            port: databasePort,
            username: databaseUser,
            password: databasePassword,
            database: databaseName,
            tlsConfiguration: tlsConfiguration
        ),
        as: .mysql
    )

    try routes(app)
}
