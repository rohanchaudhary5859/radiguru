import Foundation

// MARK: - Verified Doctor Levels
enum VerifiedLevel: String, Codable {
    case bronze = "bronze"
    case silver = "silver"
    case gold = "gold"
    case platinum = "platinum"
    
    var displayName: String {
        switch self {
        case .bronze: return "Bronze Doctor"
        case .silver: return "Silver Doctor"
        case .gold: return "Gold Doctor"
        case .platinum: return "Platinum Doctor"
        }
    }
    
    var requirements: [String] {
        switch self {
        case .bronze: return ["Valid Medical License", "Profile Complete"]
        case .silver: return ["5+ Cases Shared", "50+ Followers"]
        case .gold: return ["20+ Cases Shared", "500+ Followers", "50+ Helpful Comments"]
        case .platinum: return ["50+ Cases Shared", "2000+ Followers", "Hospital Affiliation", "Published Research"]
        }
    }
    
    var badgeColor: String {
        switch self {
        case .bronze: return "#CD7F32"
        case .silver: return "#C0C0C0"
        case .gold: return "#FFD700"
        case .platinum: return "#E5E4E2"
        }
    }
}

struct VerifiedDoctor: Identifiable, Codable {
    let id: String
    let userId: String
    let level: VerifiedLevel
    let verifiedAt: Date
    let licenseNumber: String
    let licenseExpiry: Date
    let hospitalAffiliations: [String]
    let publicationsCount: Int
}
