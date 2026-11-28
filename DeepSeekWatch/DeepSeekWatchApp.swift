import SwiftUI

@main
struct DeepSeekWatchApp: App {
    @StateObject private var model = ChatViewModel()
    var body: some Scene {
        WindowGroup { ContentView(model: model) }
    }
}
