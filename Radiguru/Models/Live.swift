import Foundation

// MARK: - Live Session Model
struct LiveSession: Identifiable, Codable {
    let id: String
    let doctorId: String
    let doctor: Doctor
    var title: String
    var description: String
    var thumbnail: String?
    var status: LiveStatus
    var viewersCount: Int
    var likesCount: Int
    var commentsCount: Int
    var guestDoctorIds: [String]
    var tags: [String]
    var hashtags: [String]
    let startedAt: Date
    let endedAt: Date?
}

enum LiveStatus: String, Codable {
    case scheduled = "scheduled"
    case live = "live"
    case ended = "ended"
    case archived = "archived"
}

// MARK: - Live Comment
struct LiveComment: Identifiable, Codable {
    let id: String
    let liveSessionId: String
    let doctor: Doctor
    var text: String
    var mentions: [String]
    let createdAt: Date
}

// MARK: - Live Reaction
struct LiveReaction: Codable {
    let liveSessionId: String
    let doctorId: String
    let reactionType: String // emoji
    let createdAt: Date
}
