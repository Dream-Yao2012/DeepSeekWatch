import SwiftUI

struct SettingsView: View {
    @ObservedObject var model: ChatViewModel
    var body: some View {
        Form {
            Section("DeepSeek API") {
                SecureField("API Key", text: $model.apiKey)
                Button("保存到 Keychain") { model.saveKey() }
                Text("API Key 只保存在 Apple Watch Keychain，不会进入代码仓库。")
                    .font(.footnote).foregroundStyle(.secondary)
            }
        }.navigationTitle("设置")
    }
}
