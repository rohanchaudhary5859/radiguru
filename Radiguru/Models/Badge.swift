import Foundation

// MARK: - Badge Model & Manager
struct Badge: Identifiable, Codable {
    let id: String
    let name: String
    let description: String
    let iconName: String
    let color: String
    let requirement: String
    let awardedAt: Date?
}

class BadgeManager {
    static let shared = BadgeManager()

    private var userBadges: [String: [Badge]] = [:]

    func availableBadges() -> [Badge] {
        return [
            Badge(id: "b1", name: "Case Master", description: "10+ cases shared", iconName: "star.fill",
                  color: "#FFD700", requirement: "10_cases", awardedAt: nil),
            Badge(id: "b2", name: "Helpful Doctor", description: "50+ helpful comments", iconName: "heart.fill",
                  color: "#FF69B4", requirement: "50_comments", awardedAt: nil),
            Badge(id: "b3", name: "Reel Star", description: "100+ reel views", iconName: "film.fill",
                  color: "#1E90FF", requirement: "100_views", awardedAt: nil),
            Badge(id: "b4", name: "Knowledge Hub", description: "Encyclopedia contributions", iconName: "book.fill",
                  color: "#228B22", requirement: "encyclopedia", awardedAt: nil),
            Badge(id: "b5", name: "Community Leader", description: "Hospital group moderator", iconName: "crown.fill",
                  color: "#FF8C00", requirement: "moderator", awardedAt: nil)
        ]
    }

    func awardBadge(userId: String, badgeId: String) {
        var badges = userBadges[userId] ?? []
        if let idx = availableBadges().firstIndex(where: { $0.id == badgeId }) {
            var badge = availableBadges()[idx]
            badge.awardedAt = Date()
            badges.append(badge)
            userBadges[userId] = badges
        }
    }

    func userBadges(userId: String) -> [Badge] {
        return userBadges[userId] ?? []
    }
}
