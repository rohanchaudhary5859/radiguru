import Foundation

// MARK: - Hospital Collaboration Models
struct Hospital: Identifiable, Codable {
    let id: String
    let name: String
    let city: String
    let state: String
    let country: String
    let specialities: [String]
    let memberCount: Int
    let createdAt: Date
    let isVerified: Bool
}

struct HospitalGroup: Identifiable, Codable {
    let id: String
    let hospitalId: String
    let name: String
    let description: String
    let memberIds: [String]
    let caseIds: [String]
    let createdAt: Date
    let updatedAt: Date
}

struct SharedFeedItem: Identifiable, Codable {
    let id: String
    let caseId: String
    let hospitalId: String
    let authorId: String
    let title: String
    let summary: String
    let tags: [String]
    let likes: Int
    let comments: Int
    let createdAt: Date
}
