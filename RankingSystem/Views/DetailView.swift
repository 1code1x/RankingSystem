import SwiftUI

struct DetailView: View {
    let viewModel: DetailViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ContentCardView(item: viewModel.item)

                Text("Overview")
                    .font(.title2)
                    .fontWeight(.semibold)

                Text("This detail view is where richer content, recommendations, and future personalization will appear. It already logs dwell time for analytics readiness.")
                    .font(.body)
                    .foregroundStyle(.secondary)
            }
            .padding(16)
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            viewModel.onAppear()
        }
        .onDisappear {
            viewModel.onDisappear()
        }
    }
}
