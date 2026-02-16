import Foundation
import Observation

protocol AnalyticsService {
    var sessionId: UUID { get }
    var recentEvents: [AnalyticsEvent] { get }
    var eventsFileURL: URL? { get }

    func logImpression(itemId: UUID, rankingMode: RankingMode)
    func logTap(itemId: UUID, rankingMode: RankingMode)
    func logDwell(itemId: UUID, durationSeconds: Double, rankingMode: RankingMode)
}

protocol EventSink {
    var fileURL: URL? { get }
    func write(event: AnalyticsEvent)
}

@MainActor
@Observable
final class DefaultAnalyticsService: AnalyticsService {
    private let eventSink: EventSink
    private var impressionDedupe: Set<UUID> = []
    private let maxBufferSize: Int

    let sessionId: UUID
    private(set) var recentEvents: [AnalyticsEvent] = []

    var eventsFileURL: URL? {
        eventSink.fileURL
    }

    init(eventSink: EventSink, sessionId: UUID = UUID(), maxBufferSize: Int = 200) {
        self.eventSink = eventSink
        self.sessionId = sessionId
        self.maxBufferSize = maxBufferSize
    }

    func logImpression(itemId: UUID, rankingMode: RankingMode) {
        guard impressionDedupe.insert(itemId).inserted else {
            return
        }
        logEvent(type: .impression, itemId: itemId, rankingMode: rankingMode, metadata: [:])
    }

    func logTap(itemId: UUID, rankingMode: RankingMode) {
        logEvent(type: .tap, itemId: itemId, rankingMode: rankingMode, metadata: [:])
    }

    func logDwell(itemId: UUID, durationSeconds: Double, rankingMode: RankingMode) {
        let formatted = String(format: "%.2f", durationSeconds)
        logEvent(
            type: .dwell,
            itemId: itemId,
            rankingMode: rankingMode,
            metadata: ["durationSeconds": formatted]
        )
    }

    private func logEvent(
        type: AnalyticsEvent.EventType,
        itemId: UUID,
        rankingMode: RankingMode,
        metadata: [String: String]
    ) {
        var enrichedMetadata = metadata
        enrichedMetadata["rankingMode"] = rankingMode.rawValue
        let event = AnalyticsEvent(
            eventId: UUID(),
            type: type,
            itemId: itemId,
            timestamp: Date(),
            sessionId: sessionId,
            metadata: enrichedMetadata
        )
        eventSink.write(event: event)
        recentEvents.insert(event, at: 0)
        if recentEvents.count > maxBufferSize {
            recentEvents.removeLast(recentEvents.count - maxBufferSize)
        }
    }
}
