import SwiftUI

struct AnalyticsDebugView: View {
    @Bindable var analyticsService: DefaultAnalyticsService

    var body: some View {
        List {
            Section("Recent Events") {
                if analyticsService.recentEvents.isEmpty {
                    Text("No events yet. Interact with the feed to generate analytics.")
                        .foregroundStyle(.secondary)
                }
                ForEach(analyticsService.recentEvents.prefix(50)) { event in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(event.type.rawValue.capitalized)
                            .font(.headline)
                        Text(event.timestamp.formatted(date: .numeric, time: .standard))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text("Item: \(event.itemId.uuidString.prefix(8)) • Session: \(event.sessionId.uuidString.prefix(8))")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                        if !event.metadata.isEmpty {
                            Text(event.metadata.map { "\($0.key): \($0.value)" }.sorted().joined(separator: " • "))
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }

            Section("Export") {
                if let fileURL = analyticsService.eventsFileURL {
                    ShareLink("Export logs", item: fileURL)
                } else {
                    Text("Log file unavailable")
                        .foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("Analytics Debug")
    }
}
