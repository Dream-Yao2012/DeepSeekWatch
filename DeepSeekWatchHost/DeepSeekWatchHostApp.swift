import SwiftUI

@main
struct DeepSeekWatchHostApp: App {
    var body: some Scene {
        WindowGroup {
            VStack(spacing: 12) {
                Image(systemName: "applewatch")
                    .font(.largeTitle)
                Text("DeepSeekWatch")
                    .font(.headline)
                Text("请在 Apple Watch 上打开 DeepSeekWatch。")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
    }
}
