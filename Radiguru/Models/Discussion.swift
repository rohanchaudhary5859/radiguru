import Foundation

// MARK: - Discussion Models
struct ClinicalDiscussion: Identifiable, Codable {
    let id: String
    let caseId: String
    let title: String
    let initiatedBy: String
    var suggestions: [ClinicalSuggestion] = []
    var votes: [ClinicalVote] = []
    let createdAt: Date
}

struct ClinicalSuggestion: Identifiable, Codable {
    let id: String
    let authorId: String
    let step: Int
    let title: String
    let description: String
    let reasoning: String
    let attachments: [String] // URLs
    let upvotes: Int
    let downvotes: Int
}

struct ClinicalVote: Identifiable, Codable {
    let id: String
    let voterId: String
    let suggestionId: String
    let isUpvote: Bool
}

struct DiscussionThread: Identifiable, Codable {
    let id: String
    let caseId: String
    var discussions: [ClinicalDiscussion] = []
    let createdAt: Date
}
