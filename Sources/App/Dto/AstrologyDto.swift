
import Foundation
import Vapor

/*
 {
 "date_range": "Mar 21 - Apr 20",
 "current_date": "December 2, 2022",
 "description": "It will be tempting to share a secret with someone you've been dying to bond with, but if you do, you may alienate someone else. Don't chance it. Keep quiet and you'll also keep the confidence of both loved ones.",
 "compatibility": "Leo",
 "mood": "Collaborative",
 "color": "Shadow Black",
 "lucky_number": "64",
 "lucky_time": "5pm"
 }
 */
struct AstrologyDto: Codable, Content {
    let dateRange: String
    let currentDate: String
    let description: String
    let compatibility: String
    let mood: String
    let color: String
    let luckyNumber: String
    let luckyTime: String
}
