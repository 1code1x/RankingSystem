import Foundation

struct ContentItem: Identifiable, Hashable, Codable {
    let id: UUID
    let title: String
    let description: String
    let tags: [String]
    let popularityScore: Int
    let publishedAt: Date
    let imageURL: URL?
}
