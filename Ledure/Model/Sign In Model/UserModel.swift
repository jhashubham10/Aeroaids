import Foundation

struct UserModel {
    var phoneNumber: String
}

// Model to parse API error responses
struct ApiErrorResponse: Codable {
    let message: String
    let status: Int
    let data: [String]?
    let errors: String?
}
