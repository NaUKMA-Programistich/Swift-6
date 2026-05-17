
import Foundation
import Vapor

/*
 {"sign": "aries", "prediction": "You'll have a nice day"}
 */
struct ForesightDto: Codable, Content {
    let sign: String
    let prediction: String
}
