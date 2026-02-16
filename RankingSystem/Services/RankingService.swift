import Foundation

struct RankingService {
    func rank(items: [ContentItem], mode: RankingMode) -> [ContentItem] {
        switch mode {
        case .popularity:
            return items.sorted { lhs, rhs in
                if lhs.popularityScore != rhs.popularityScore {
                    return lhs.popularityScore > rhs.popularityScore
                }
                if lhs.publishedAt != rhs.publishedAt {
                    return lhs.publishedAt > rhs.publishedAt
                }
                return lhs.id.uuidString < rhs.id.uuidString
            }
        case .recency:
            return items.sorted { lhs, rhs in
                if lhs.publishedAt != rhs.publishedAt {
                    return lhs.publishedAt > rhs.publishedAt
                }
                if lhs.popularityScore != rhs.popularityScore {
                    return lhs.popularityScore > rhs.popularityScore
                }
                return lhs.id.uuidString < rhs.id.uuidString
            }
        }
    }
}
