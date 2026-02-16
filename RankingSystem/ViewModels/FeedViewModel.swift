import Foundation
import Observation

@MainActor
@Observable
final class FeedViewModel {
    private(set) var items: [ContentItem] = []
    var rankingMode: RankingMode = .popularity {
        didSet {
            applyRanking()
        }
    }

    private let repository: any ContentRepository
    private let rankingService: RankingService
    private let analyticsService: AnalyticsService

    init(
        repository: any ContentRepository,
        rankingService: RankingService,
        analyticsService: AnalyticsService
    ) {
        self.repository = repository
        self.rankingService = rankingService
        self.analyticsService = analyticsService
        load()
    }

    func logImpression(for item: ContentItem) {
        analyticsService.logImpression(itemId: item.id, rankingMode: rankingMode)
    }

    func logTap(for item: ContentItem) {
        analyticsService.logTap(itemId: item.id, rankingMode: rankingMode)
    }

    func detailViewModel(for item: ContentItem) -> DetailViewModel {
        DetailViewModel(item: item, rankingMode: rankingMode, analyticsService: analyticsService)
    }

    private func load() {
        let content = repository.fetchContent()
        items = rankingService.rank(items: content, mode: rankingMode)
    }

    private func applyRanking() {
        items = rankingService.rank(items: items, mode: rankingMode)
    }
}
