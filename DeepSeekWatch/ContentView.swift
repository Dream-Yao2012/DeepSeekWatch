import SwiftUI

struct ContentView: View {
    @ObservedObject var model: ChatViewModel
    var body: some View {
        NavigationStack {
            VStack(spacing: 6) {
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 8) {
                        ForEach(model.messages) { message in
                            HStack {
                                if message.role == .user { Spacer() }
                                Text(message.content).font(.footnote).padding(8)
                                    .background(message.role == .user ? Color.accentColor : Color.secondary.opacity(0.18),
                                                in: RoundedRectangle(cornerRadius: 12))
                                    .foregroundStyle(message.role == .user ? .white : .primary)
                                if message.role != .user { Spacer() }
                            }
                        }
                        if model.sending { ProgressView() }
                    }
                }
                HStack {
                    TextField("问点什么…", text: $model.draft, axis: .vertical)
                    Button(action: model.send) { Image(systemName: "arrow.up.circle.fill") }
                }
            }.padding(6).navigationTitle("DeepSeek")
                .toolbar { NavigationLink(destination: SettingsView(model: model)) {
                    Image(systemName: "gearshape")
                }}
                .alert("请求失败", isPresented: Binding(get: { model.error != nil },
                    set: { if !$0 { model.error = nil } })) {
                    Button("好") { model.error = nil }
                } message: { Text(model.error ?? "") }
        }
    }
}
