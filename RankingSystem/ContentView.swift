import SwiftUI

struct ContentView: View {
    @State private var viewModel: FeedViewModel
    private let analyticsService: DefaultAnalyticsService

    init(appModel: AppModel) {
        self.analyticsService = appModel.analyticsService
        _viewModel = State(
            initialValue: FeedViewModel(
                repository: appModel.contentRepository,
                rankingService: appModel.rankingService,
                analyticsService: appModel.analyticsService
            )
        )
    }

    var body: some View {
        FeedView(viewModel: viewModel, analyticsService: analyticsService)
    }
}

#Preview {
    ContentView(appModel: AppModel())
}
