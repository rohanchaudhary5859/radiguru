import Foundation

// MARK: - Analytics Model
struct Analytics: Codable {
    var totalImpressions: Int
    var totalReaches: Int
    var profileVisits: Int
    var followerGrowth: Int
    var engagementRate: Double
    var topPostsPerformance: [PostAnalytics]
    var audienceDemographics: AudienceDemographics
    var bestPerformingTime: String
    var bestPerformingDay: String
}

// MARK: - Post Analytics
struct PostAnalytics: Identifiable, Codable {
    let id: String
    let postId: String
    var impressions: Int
    var reaches: Int
    var likes: Int
    var comments: Int
    var shares: Int
    var saves: Int
    var clicks: Int
    var engagementRate: Double
}

// MARK: - Audience Demographics
struct AudienceDemographics: Codable {
    var specialitiesBreakdown: [String: Int]
    var genderDistribution: [String: Double]
    var ageGroupDistribution: [String: Double]
    var topCities: [String]
    var topCountries: [String]
    var deviceTypes: [String: Double]
}

// MARK: - Insights
struct Insights: Codable {
    var weeklyAnalytics: [DailyAnalytics]
    var monthlyAnalytics: [WeeklyAnalytics]
}

struct DailyAnalytics: Codable {
    let date: Date
    var impressions: Int
    var profileVisits: Int
    var followerCount: Int
}

struct WeeklyAnalytics: Codable {
    let week: Int
    var impressions: Int
    var reaches: Int
    var engagementRate: Double
    var newFollowers: Int
}
