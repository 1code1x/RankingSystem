import Foundation

struct AnalyticsEvent: Identifiable, Hashable, Codable {
    enum EventType: String, Codable {
        case impression
        case tap
        case dwell
    }

    let eventId: UUID
    let type: EventType
    let itemId: UUID
    let timestamp: Date
    let sessionId: UUID
    let metadata: [String: String]

    var id: UUID {
        eventId
    }
}
