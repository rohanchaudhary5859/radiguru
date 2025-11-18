import Foundation

// MARK: - Case Insights Model
struct CaseInsights: Codable {
    let caseId: String
    let viewsCount: Int
    let likesCount: Int
    let commentsCount: Int
    let sharesCount: Int
    let savesCount: Int
    let uniqueViewers: Int
    let engagementRate: Double
    let topReferringSources: [String]
    let audienceDemographics: AudienceDemographics
    let peakEngagementTime: String
}

struct AudienceDemographics: Codable {
    let specialitiesInterested: [String: Int]
    let experienceLevels: [String: Int]
    let geographicDistribution: [String: Int]
}
