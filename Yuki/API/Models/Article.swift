import Foundation

struct ArticleResponse: Codable {
    let article: Article
}

struct Article: Codable {
    let title: String
    let text: String
    let links: [String]
    let imageUrl: String?
}
