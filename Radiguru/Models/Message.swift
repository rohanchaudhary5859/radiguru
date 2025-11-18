import Foundation

// MARK: - Chat Model
struct Chat: Identifiable, Codable {
    let id: String
    let participantIds: [String]
    let participants: [Doctor]
    var lastMessage: Message?
    var unreadCount: Int
    var isGroup: Bool
    var groupName: String?
    var groupImageURL: String?
    let createdAt: Date
    var updatedAt: Date
}

// MARK: - Message Model
struct Message: Identifiable, Codable {
    let id: String
    let chatId: String
    let senderId: String
    let sender: Doctor
    var content: MessageContent
    var readBy: [String]
    var reactions: [String: [String]] // emoji -> [doctorIds]
    let createdAt: Date
    var updatedAt: Date
    var isVanished: Bool
}

// MARK: - Message Content
enum MessageContent: Codable {
    case text(text: String, mentions: [String])
    case image(url: String, caption: String?)
    case video(url: String, thumbnail: String, caption: String?)
    case document(url: String, fileName: String, fileSize: Int)
    case voiceNote(url: String, duration: Double)
}

// MARK: - Message Status
enum MessageStatus: String, Codable {
    case pending = "pending"
    case sent = "sent"
    case delivered = "delivered"
    case read = "read"
    case failed = "failed"
}

// MARK: - Call Model
struct Call: Identifiable, Codable {
    let id: String
    let chatId: String
    let initiatorId: String
    let recipientId: String
    var callType: CallType
    var status: CallStatus
    var duration: Int? // in seconds
    let startedAt: Date
    let endedAt: Date?
}

enum CallType: String, Codable {
    case audio = "audio"
    case video = "video"
}

enum CallStatus: String, Codable {
    case incoming = "incoming"
    case outgoing = "outgoing"
    case active = "active"
    case ended = "ended"
    case declined = "declined"
    case missed = "missed"
}
