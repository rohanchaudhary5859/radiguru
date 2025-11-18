import Foundation

// MARK: - Smart Feed Algorithm
struct SmartFeedItem: Identifiable, Codable {
    let id: String
    let caseId: String
    let authorId: String
    let score: Double // 0-100
    let reason: String
}

class SmartFeedManager {
    static let shared = SmartFeedManager()

    func scoreCase(_ caseItem: MedicalCase, userSpeciality: String, userExperience: String) -> Double {
        var score: Double = 50

        // Specialty match (40%)
        if caseItem.tags.contains(userSpeciality) {
            score += 40
        }

        // Recent cases boost (30%)
        let daysSinceCreation = Calendar.current.dateComponents([.day], from: caseItem.createdAt, to: Date()).day ?? 0
        if daysSinceCreation < 7 {
            score += 30
        }

        // Engagement (20%)
        let engagementBoost = min(Double(caseItem.likesCount + caseItem.commentsCount) / 10, 20)
        score += engagementBoost

        // Authority (10%)
        if caseItem.isVerified {
            score += 10
        }

        return min(score, 100)
    }

    func generateSmartFeed(cases: [MedicalCase], userProfile: User) -> [SmartFeedItem] {
        return cases.map { caseItem in
            let score = scoreCase(caseItem, userSpeciality: userProfile.speciality, userExperience: userProfile.experienceLevel)
            return SmartFeedItem(
                id: caseItem.id,
                caseId: caseItem.id,
                authorId: caseItem.authorId,
                score: score,
                reason: deriveReason(score: score, caseSpeciality: caseItem.tags.first ?? "")
            )
        }.sorted { $0.score > $1.score }
    }

    private func deriveReason(score: Double, caseSpeciality: String) -> String {
        if score >= 80 {
            return "Highly relevant to your speciality"
        } else if score >= 60 {
            return "Popular in your network"
        } else {
            return "New case in \(caseSpeciality)"
        }
    }
}
