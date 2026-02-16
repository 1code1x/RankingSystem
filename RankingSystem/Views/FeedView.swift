import SwiftUI

struct FeedView: View {
    @Bindable var viewModel: FeedViewModel
    private let analyticsService: DefaultAnalyticsService

    init(viewModel: FeedViewModel, analyticsService: DefaultAnalyticsService) {
        self.viewModel = viewModel
        self.analyticsService = analyticsService
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(viewModel.items) { item in
                        NavigationLink {
                            DetailView(viewModel: viewModel.detailViewModel(for: item))
                        } label: {
                            ContentCardView(item: item)
                                .onAppear {
                                    viewModel.logImpression(for: item)
                                }
                        }
                        .buttonStyle(.plain)
                        .simultaneousGesture(
                            TapGesture().onEnded {
                                viewModel.logTap(for: item)
                            }
                        )
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
            .navigationTitle("Personalized Feed")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink("Debug") {
                        AnalyticsDebugView(analyticsService: analyticsService)
                    }
                }
            }
            .safeAreaInset(edge: .top) {
                Picker("Ranking", selection: $viewModel.rankingMode) {
                    ForEach(RankingMode.allCases) { mode in
                        Text(mode.title).tag(mode)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .background(.thinMaterial)
            }
        }
    }
}
