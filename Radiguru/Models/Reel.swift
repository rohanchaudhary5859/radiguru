import Foundation

// MARK: - Reel Model
struct Reel: Identifiable, Codable {
    let id: String
    let doctorId: String
    let doctor: Doctor
    var videoURL: String
    var thumbnailURL: String
    var caption: String
    var description: String
    var tags: [String]
    var hashtags: [String]
    var isEducational: Bool
    var isMedicalSensitive: Bool
    var likesCount: Int
    var commentsCount: Int
    var sharesCount: Int
    var playsCount: Int
    var isLikedByCurrentUser: Bool
    var isSavedByCurrentUser: Bool
    var commentsEnabled: Bool
    let createdAt: Date
}

// MARK: - Reel Comment
struct ReelComment: Identifiable, Codable {
    let id: String
    let reelId: String
    let doctor: Doctor
    var text: String
    var mentions: [String]
    var likesCount: Int
    var isLikedByCurrentUser: Bool
    let createdAt: Date
}
