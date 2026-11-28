import Foundation

struct DeepSeekAPIClient {
    private struct Request: Encodable {
        let model: String
        let messages: [Message]
    }
    private struct Message: Codable {
        let role: String
        let content: String
    }
    private struct Response: Decodable {
        struct Choice: Decodable { let message: Message }
        let choices: [Choice]
    }

    func send(messages: [ChatMessage], apiKey: String) async throws -> String {
        var request = URLRequest(url: URL(string: "https://api.deepseek.com/chat/completions")!)
        request.httpMethod = "POST"
        request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(Request(model: "deepseek-chat",
            messages: messages.map { Message(role: $0.role.rawValue, content: $0.content) }))
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw NSError(domain: "DeepSeek", code: 1, userInfo: [NSLocalizedDescriptionKey: "DeepSeek 请求失败"])
        }
        guard let text = try JSONDecoder().decode(Response.self, from: data).choices.first?.message.content else {
            throw NSError(domain: "DeepSeek", code: 2, userInfo: [NSLocalizedDescriptionKey: "响应为空"])
        }
        return text
    }
}
