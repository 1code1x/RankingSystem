import Foundation

protocol ContentRepository {
    func fetchContent() -> [ContentItem]
}

struct SeedContentRepository: ContentRepository {
    func fetchContent() -> [ContentItem] {
        let baseDate = Calendar.current.date(byAdding: .day, value: -60, to: Date()) ?? Date()
        let titles = [
            "Designing Calm Interfaces",
            "Swift Concurrency Patterns",
            "City Walks and Hidden Cafes",
            "Healthy Dinners in 20 Minutes",
            "Productivity for Creators",
            "Deep Dive: SwiftUI Layout",
            "Trail Running Essentials",
            "Minimalist Home Office",
            "Weekend Photography Guide",
            "Music Theory for Everyone"
        ]
        let tagPool = [
            "swift", "design", "health", "travel", "photography",
            "productivity", "music", "food", "outdoors", "ios"
        ]

        return (1...40).map { index in
            let title = titles[(index - 1) % titles.count]
            let description = "A concise guide with practical tips and clear examples to help you explore \(title.lowercased())."
            let tags = [tagPool[index % tagPool.count], tagPool[(index + 3) % tagPool.count]]
            let popularity = 20 + (index * 7 % 81)
            let publishedAt = Calendar.current.date(byAdding: .day, value: -(index * 2), to: baseDate) ?? baseDate

            return ContentItem(
                id: UUID(uuidString: String(format: "00000000-0000-0000-0000-%012d", index)) ?? UUID(),
                title: title + " #\(index)",
                description: description,
                tags: tags,
                popularityScore: popularity,
                publishedAt: publishedAt,
                imageURL: nil
            )
        }
    }
}
