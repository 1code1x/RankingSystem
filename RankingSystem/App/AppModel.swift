import Foundation
import Observation

@MainActor
@Observable
final class AppModel {
    let analyticsService: DefaultAnalyticsService
    let contentRepository: any ContentRepository
    let rankingService: RankingService

    init() {
        self.analyticsService = DefaultAnalyticsService(eventSink: FileEventSink())
        self.contentRepository = SeedContentRepository()
        self.rankingService = RankingService()
    }
}
