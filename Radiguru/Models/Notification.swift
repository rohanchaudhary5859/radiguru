import Foundation

// MARK: - Notification Model
struct Notification: Identifiable, Codable {
    let id: String
    let userId: String
    var type: NotificationType
    var title: String
    var body: String
    var imageURL: String?
    var actionData: String? // JSON encoded data
    var isRead: Bool
    let createdAt: Date
}

// MARK: - Notification Type
enum NotificationType: String, Codable {
    case like = "like"
    case comment = "comment"
    case mention = "mention"
    case follow = "follow"
    case storyReaction = "story_reaction"
    case followRequest = "follow_request"
    case verificationUpdate = "verification_update"
    case caseCollaboration = "case_collaboration"
    case savedCaseReminder = "saved_case_reminder"
    case liveEvent = "live_event"
    case directMessage = "direct_message"
    case storyReply = "story_reply"
}
