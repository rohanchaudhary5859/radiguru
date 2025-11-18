import Foundation

// MARK: - User Model
struct Doctor: Identifiable, Codable {
    let id: String
    var fullName: String
    var email: String
    var phone: String
    var medicalRegistrationNumber: String
    var speciality: String
    var hospital: String
    var profileImageURL: String?
    var bio: String
    var isVerified: Bool
    var degrees: [String]
    var followerCount: Int
    var followingCount: Int
    var postCount: Int
    var profileLink: String?
    var isActivityStatusEnabled: Bool
    var isOnline: Bool
    var lastSeenAt: Date?
    var createdAt: Date
    var updatedAt: Date
}

// MARK: - Doctor Verification Model
struct DoctorVerification: Identifiable, Codable {
    let id: String
    let doctorId: String
    var medicalDegreeURL: String
    var governmentIDURL: String
    var verificationStatus: VerificationStatus
    var approvedAt: Date?
    var rejectionReason: String?
    var submittedAt: Date
}

enum VerificationStatus: String, Codable {
    case pending = "pending"
    case approved = "approved"
    case rejected = "rejected"
}

// MARK: - Authentication
struct AuthResponse: Codable {
    let token: String
    let refreshToken: String
    let user: Doctor
    let expiresIn: Int
}

struct LoginRequest: Codable {
    let emailOrPhone: String
    let password: String
}

struct SignupRequest: Codable {
    let fullName: String
    let email: String
    let phone: String
    let medicalRegistrationNumber: String
    let speciality: String
    let hospital: String
    let password: String
    let medicalDegreeURL: String
    let governmentIDURL: String
}
