import Foundation
import Testing
@testable import RankingSystem

@MainActor
struct RankingSystemTests {
    @Test func rankingByPopularityUsesTieBreakers() async throws {
        let rankingService = RankingService()
        let baseDate = Date(timeIntervalSince1970: 1_700_000_000)
        let itemA = ContentItem(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000001")!,
            title: "A",
            description: "A",
            tags: [],
            popularityScore: 80,
            publishedAt: baseDate,
            imageURL: nil
        )
        let itemB = ContentItem(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000002")!,
            title: "B",
            description: "B",
            tags: [],
            popularityScore: 80,
            publishedAt: baseDate.addingTimeInterval(10),
            imageURL: nil
        )
        let itemC = ContentItem(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000003")!,
            title: "C",
            description: "C",
            tags: [],
            popularityScore: 90,
            publishedAt: baseDate.addingTimeInterval(-10),
            imageURL: nil
        )

        let ranked = rankingService.rank(items: [itemA, itemB, itemC], mode: .popularity)
        #expect(ranked.map { $0.id } == [itemC.id, itemB.id, itemA.id])
    }

    @Test func rankingByRecencyUsesTieBreakers() async throws {
        let rankingService = RankingService()
        let baseDate = Date(timeIntervalSince1970: 1_700_000_000)
        let itemA = ContentItem(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000010")!,
            title: "A",
            description: "A",
            tags: [],
            popularityScore: 10,
            publishedAt: baseDate,
            imageURL: nil
        )
        let itemB = ContentItem(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000011")!,
            title: "B",
            description: "B",
            tags: [],
            popularityScore: 50,
            publishedAt: baseDate,
            imageURL: nil
        )
        let itemC = ContentItem(
            id: UUID(uuidString: "00000000-0000-0000-0000-000000000012")!,
            title: "C",
            description: "C",
            tags: [],
            popularityScore: 5,
            publishedAt: baseDate.addingTimeInterval(3600),
            imageURL: nil
        )

        let ranked = rankingService.rank(items: [itemA, itemB, itemC], mode: .recency)
        #expect(ranked.map { $0.id } == [itemC.id, itemB.id, itemA.id])
    }

    @Test func impressionDedupeLogsOncePerSession() async throws {
        let eventSink = InMemoryEventSink()
        let analyticsService = DefaultAnalyticsService(eventSink: eventSink, sessionId: UUID())
        let itemId = UUID()

        analyticsService.logImpression(itemId: itemId, rankingMode: .popularity)
        analyticsService.logImpression(itemId: itemId, rankingMode: .popularity)

        #expect(analyticsService.recentEvents.count == 1)
        #expect(analyticsService.recentEvents.first?.type == .impression)
    }
}
