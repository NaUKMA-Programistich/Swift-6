import Vapor

func routes(_ app: Application) throws {
    let api = AstrologyApi()

    app.get("prediction") { req -> ForesightDto in
        let birthday = try req.content.get(String.self, at: "birthday")
        let day = try req.content.get(String.self, at: "day")
        return api.getForesight(birthday: birthday, day: day) ?? ForesightDto(sign: "error", prediction: "error")
    }
}
