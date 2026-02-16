import SwiftUI

struct ContentCardView: View {
    let item: ContentItem

    private var formattedDate: String {
        item.publishedAt.formatted(date: .abbreviated, time: .omitted)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color.orange.opacity(0.2), Color.yellow.opacity(0.2)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                Image(systemName: "photo")
                    .font(.system(size: 32, weight: .medium))
                    .foregroundStyle(.secondary)
            }
            .frame(height: 140)

            VStack(alignment: .leading, spacing: 8) {
                Text(item.title)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(item.description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(3)

                if !item.tags.isEmpty {
                    HStack(spacing: 6) {
                        ForEach(item.tags.prefix(3), id: \.self) { tag in
                            Text(tag.uppercased())
                                .font(.caption2)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.gray.opacity(0.15))
                                .clipShape(Capsule())
                        }
                    }
                }

                HStack(spacing: 12) {
                    Label("\(item.popularityScore)", systemImage: "flame.fill")
                        .foregroundStyle(.orange)
                    Label(formattedDate, systemImage: "calendar")
                        .foregroundStyle(.secondary)
                }
                .font(.caption)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(uiColor: .secondarySystemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.black.opacity(0.05), lineWidth: 1)
        )
    }
}
