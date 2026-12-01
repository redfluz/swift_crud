import Vapor

func routes(_ app: Application) throws {
    let controller = UserController()

    app.get(use: controller.index)
    app.get("users", "new", use: controller.createForm)
    app.post("users", use: controller.create)
    app.get("users", ":id", "edit", use: controller.editForm)
    app.post("users", ":id", use: controller.update)
    app.post("users", ":id", "delete", use: controller.delete)
}
