import Foundation

struct RandomArticlesResponse: Codable {
    let articles: [ArticleDescription]
}

struct ArticleResponse: Codable {
    let article: Article
}

struct ArticleDescription: Codable {
    let title: String
    let thumbnailUrl: String?
    let description: String
}

struct Article: Codable {
    let title: String
    let text: String
    let links: [String]
    let imageUrl: String?
}
