import Foundation

// MARK: - Profile Models
struct Profile: Identifiable, Codable {
    let id: String
    var username: String
    var fullName: String
    var bio: String
    var profileImage: String? // URL
    var coverImage: String? // URL
    var speciality: String
    var experienceYears: Int
    var qualifications: [String]
    var hospitalAffiliation: String?
    var availabilityStatus: String // available, busy, offline
    var contactNumber: String
    var email: String
    var website: String?
    var socialLinks: [String: String]
    var followers: Int
    var following: Int
    var postsCount: Int
    var reelsCount: Int
    var casesCount: Int
    var verificationLevel: VerifiedLevel?
    var badges: [Badge]
    var createdAt: Date
    var updatedAt: Date
    var isPrivate: Bool
    var blockedUsers: [String]
}

struct ProfileStats: Codable {
    let userId: String
    let totalViews: Int
    let totalLikes: Int
    let totalComments: Int
    let totalShares: Int
    let engagementRate: Double
    let followerGrowth: [Date: Int] // for analytics
}

struct ProfileUpdate: Codable {
    var fullName: String?
    var username: String?
    var bio: String?
    var profileImage: Data? // for upload
    var coverImage: Data? // for upload
    var speciality: String?
    var experienceYears: Int?
    var qualifications: [String]?
    var hospitalAffiliation: String?
    var availabilityStatus: String?
    var contactNumber: String?
    var email: String?
    var website: String?
    var isPrivate: Bool?
}

struct UserActivity: Identifiable, Codable {
    let id: String
    let userId: String
    let activityType: String // posted, commented, liked, shared
    let targetId: String // post/case/reel ID
    let timestamp: Date
    let description: String
}
