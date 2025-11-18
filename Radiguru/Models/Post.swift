import Foundation

// MARK: - Post Model
struct Post: Identifiable, Codable {
    let id: String
    let doctorId: String
    let doctor: Doctor
    var caption: String
    var images: [PostImage]
    var location: String?
    var tags: [String]
    var hashtags: [String]
    var caseDetails: CaseDetails?
    var likesCount: Int
    var commentsCount: Int
    var sharesCount: Int
    var isLikedByCurrentUser: Bool
    var isSavedByCurrentUser: Bool
    var commentsEnabled: Bool
    var likesVisible: Bool
    var createdAt: Date
    var updatedAt: Date
}

// MARK: - Post Image
struct PostImage: Identifiable, Codable {
    let id: String
    let imageURL: String
    let blurHash: String?
    let isMedicalSensitive: Bool
    let isBlurred: Bool
}

// MARK: - Case Details
struct CaseDetails: Codable {
    var symptoms: String
    var diagnosis: String
    var procedureUsed: String
    var outcome: String
    var caseType: CaseType
    var relatedOrgans: [String]
}

enum CaseType: String, Codable {
    case diagnosis = "diagnosis"
    case procedure = "procedure"
    case outcome = "outcome"
    case research = "research"
    case education = "education"
}

// MARK: - Comment
struct Comment: Identifiable, Codable {
    let id: String
    let postId: String
    let doctor: Doctor
    var text: String
    var mentions: [String]
    var likesCount: Int
    var isLikedByCurrentUser: Bool
    let createdAt: Date
    let updatedAt: Date
}

// MARK: - Like
struct Like: Identifiable, Codable {
    let id: String
    let postId: String?
    let commentId: String?
    let doctorId: String
    let doctor: Doctor
    let createdAt: Date
}

// MARK: - Share
struct Share: Identifiable, Codable {
    let id: String
    let postId: String
    let fromDoctorId: String
    let toDoctorId: String
    let shareType: ShareType
    let createdAt: Date
}

enum ShareType: String, Codable {
    case direct = "direct"
    case story = "story"
    case external = "external"
}
