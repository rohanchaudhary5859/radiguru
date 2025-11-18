import Foundation

// MARK: - Story Model
struct Story: Identifiable, Codable {
    let id: String
    let doctorId: String
    let doctor: Doctor
    var content: StoryContent
    var storyType: StoryType
    var viewedBy: [String]
    var reactions: [String: Int]
    let expiresAt: Date
    let createdAt: Date
}

enum StoryType: String, Codable {
    case image = "image"
    case video = "video"
    case text = "text"
    case caseSummary = "case_summary"
}

// MARK: - Story Content
enum StoryContent: Codable {
    case image(url: String, blurHash: String?)
    case video(url: String, thumbnail: String)
    case text(text: String, backgroundColor: String, textColor: String)
    case caseSummary(caseId: String, summary: String)
}

// MARK: - Story Sticker
struct StorySticker: Identifiable, Codable {
    let id: String
    let type: StickerType
    let position: CGPoint
    let rotation: Double
    let scale: Double
    var content: String?
}

enum StickerType: String, Codable {
    case poll = "poll"
    case question = "question"
    case quiz = "quiz"
    case slider = "slider"
    case countdown = "countdown"
    case music = "music"
    case link = "link"
    case mention = "mention"
    case hashtag = "hashtag"
}

// MARK: - Story Highlight
struct StoryHighlight: Identifiable, Codable {
    let id: String
    let doctorId: String
    var name: String
    var coverImageURL: String?
    var stories: [String] // Story IDs
    let createdAt: Date
}

// MARK: - Story Reaction
struct StoryReaction: Identifiable, Codable {
    let id: String
    let storyId: String
    let doctorId: String
    var reactionType: String // emoji
    let createdAt: Date
}

// MARK: - Story View
struct StoryView: Codable {
    let storyId: String
    let viewedByDoctorId: String
    let viewedAt: Date
}
