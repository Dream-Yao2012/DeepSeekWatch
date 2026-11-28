import Foundation
import SwiftUI

@MainActor
final class ChatViewModel: ObservableObject {
    @Published private(set) var messages: [ChatMessage] = []
    @Published var draft = ""
    @Published private(set) var sending = false
    @Published var error: String?
    @Published var apiKey = ""
    private let client = DeepSeekAPIClient()
    private let keychain = KeychainStore()
    private let storageKey = "messages.v1"

    init() {
        apiKey = keychain.read() ?? ""
        if let data = UserDefaults.standard.data(forKey: storageKey) {
            messages = (try? JSONDecoder().decode([ChatMessage].self, from: data)) ?? []
        }
    }

    func send() {
        let text = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty, !sending else { return }
        draft = ""; messages.append(ChatMessage(role: .user, content: text)); persist()
        sending = true; error = nil
        Task {
            do {
                messages.append(ChatMessage(role: .assistant,
                    content: try await client.send(messages: messages, apiKey: apiKey)))
                persist()
            } catch { self.error = error.localizedDescription }
            sending = false
        }
    }

    func saveKey() {
        do { try keychain.save(apiKey.trimmingCharacters(in: .whitespacesAndNewlines)) }
        catch { self.error = error.localizedDescription }
    }

    private func persist() {
        UserDefaults.standard.set(try? JSONEncoder().encode(messages), forKey: storageKey)
    }
}
