import Foundation
import Observation

@MainActor
@Observable
final class DetailViewModel {
    let item: ContentItem
    let rankingMode: RankingMode

    private let analyticsService: AnalyticsService
    private var appearTime: Date?

    init(item: ContentItem, rankingMode: RankingMode, analyticsService: AnalyticsService) {
        self.item = item
        self.rankingMode = rankingMode
        self.analyticsService = analyticsService
    }

    func onAppear() {
        appearTime = Date()
    }

    func onDisappear() {
        guard let start = appearTime else {
            return
        }
        let duration = max(0, Date().timeIntervalSince(start))
        analyticsService.logDwell(itemId: item.id, durationSeconds: duration, rankingMode: rankingMode)
        appearTime = nil
    }
}
