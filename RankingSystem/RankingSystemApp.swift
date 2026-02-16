import SwiftUI

@main
struct RankingSystemApp: App {
    @State private var appModel = AppModel()

    var body: some Scene {
        WindowGroup {
            ContentView(appModel: appModel)
        }
    }
}
