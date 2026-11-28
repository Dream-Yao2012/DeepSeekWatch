import Foundation

struct ChatMessage: Codable, Identifiable, Equatable, Sendable {
    enum Role: String, Codable, Sendable { case user, assistant }
    let id: UUID
    let role: Role
    let content: String
    let createdAt: Date
    init(role: Role, content: String) {
        id = UUID(); self.role = role; self.content = content; createdAt = .now
    }
}
