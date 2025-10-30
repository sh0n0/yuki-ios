import Foundation

struct ReadingHistoryResponse: Codable {
    let history: [ReadingHistory]
}

struct ReadingHistory: Codable, Equatable {
    let articleId: Int
    let title: String
    let imageUrl: String?
    let createdAt: String
}
