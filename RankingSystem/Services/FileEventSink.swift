import Foundation

struct FileEventSink: EventSink {
    let fileURL: URL?
    private let encoder: JSONEncoder

    init(fileName: String = "events.jsonl") {
        let fileManager = FileManager.default
        if let documents = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first {
            let url = documents.appendingPathComponent(fileName)
            fileURL = url
            if !fileManager.fileExists(atPath: url.path) {
                fileManager.createFile(atPath: url.path, contents: nil)
            }
        } else {
            fileURL = nil
        }
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        self.encoder = encoder
    }

    func write(event: AnalyticsEvent) {
        guard let fileURL else {
            return
        }
        do {
            var data = try encoder.encode(event)
            data.append(0x0A)
            if let handle = try? FileHandle(forWritingTo: fileURL) {
                try handle.seekToEnd()
                try handle.write(contentsOf: data)
                try handle.close()
            } else {
                try data.write(to: fileURL, options: .atomic)
            }
            if let string = String(data: data, encoding: .utf8) {
                print("AnalyticsEvent:", string.trimmingCharacters(in: .whitespacesAndNewlines))
            }
        } catch {
            print("AnalyticsEvent write failed:", error.localizedDescription)
        }
    }
}

final class InMemoryEventSink: EventSink {
    let fileURL: URL? = nil
    private(set) var events: [AnalyticsEvent] = []

    func write(event: AnalyticsEvent) {
        events.append(event)
    }
}
