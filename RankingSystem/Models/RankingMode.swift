import Foundation

enum RankingMode: String, CaseIterable, Identifiable, Codable {
    case popularity
    case recency

    var id: String {
        rawValue
    }

    var title: String {
        switch self {
        case .popularity:
            return "Popularity"
        case .recency:
            return "Recency"
        }
    }
}
