import Foundation

// MARK: - Profile Recommendation Engine
class ProfileRecommendationEngine {
    static let shared = ProfileRecommendationEngine()
    
    struct RecommendedProfile: Identifiable {
        let id: String
        let profile: Profile
        let matchScore: Double
        let reasons: [String]
        let compatibilityTags: [String]
    }
    
    func generateRecommendations(for userProfile: Profile, from profiles: [Profile]) -> [RecommendedProfile] {
        var recommendations: [RecommendedProfile] = []
        
        for profile in profiles where profile.id != userProfile.id {
            let score = calculateMatchScore(userProfile: userProfile, targetProfile: profile)
            let reasons = generateMatchReasons(userProfile: userProfile, targetProfile: profile, score: score)
            let tags = generateCompatibilityTags(userProfile: userProfile, targetProfile: profile)
            
            if score > 40 { // Only include if score > 40%
                recommendations.append(RecommendedProfile(
                    id: profile.id,
                    profile: profile,
                    matchScore: score,
                    reasons: reasons,
                    compatibilityTags: tags
                ))
            }
        }
        
        return recommendations.sorted { $0.matchScore > $1.matchScore }
    }
    
    private func calculateMatchScore(userProfile: Profile, targetProfile: Profile) -> Double {
        var score: Double = 0
        var weightedTotal: Double = 0
        
        // Speciality Match (30%)
        if userProfile.speciality == targetProfile.speciality {
            score += 30
        } else {
            score += 10 // Partial match for related specialities
        }
        weightedTotal += 30
        
        // Experience Level Compatibility (25%)
        let expDiff = abs(userProfile.experienceYears - targetProfile.experienceYears)
        if expDiff <= 5 {
            score += 25
        } else if expDiff <= 15 {
            score += 15
        } else {
            score += 5
        }
        weightedTotal += 25
        
        // Verification Level (20%)
        if userProfile.verificationLevel != nil && targetProfile.verificationLevel != nil {
            score += 20
        }
        weightedTotal += 20
        
        // Engagement Level (15%)
        let userEngagement = Double(userProfile.postsCount + userProfile.reelsCount + userProfile.casesCount)
        let targetEngagement = Double(targetProfile.postsCount + targetProfile.reelsCount + targetProfile.casesCount)
        
        if abs(userEngagement - targetEngagement) < 50 {
            score += 15
        } else {
            score += 7
        }
        weightedTotal += 15
        
        // Hospital Affiliation (10%)
        if userProfile.hospitalAffiliation == targetProfile.hospitalAffiliation {
            score += 10
        }
        weightedTotal += 10
        
        return (score / weightedTotal) * 100
    }
    
    private func generateMatchReasons(userProfile: Profile, targetProfile: Profile, score: Double) -> [String] {
        var reasons: [String] = []
        
        if userProfile.speciality == targetProfile.speciality {
            reasons.append("Same speciality: \(targetProfile.speciality)")
        }
        
        if targetProfile.experienceYears >= 5 {
            reasons.append("Highly experienced: \(targetProfile.experienceYears) years")
        }
        
        if targetProfile.verificationLevel != nil {
            if let level = targetProfile.verificationLevel {
                reasons.append("Verified \(level.displayName)")
            }
        }
        
        if targetProfile.postsCount > 50 {
            reasons.append("Active contributor: \(targetProfile.postsCount) posts")
        }
        
        if targetProfile.hospitalAffiliation != nil {
            reasons.append("Hospital affiliated")
        }
        
        if targetProfile.followers > 1000 {
            reasons.append("Popular profile: \(targetProfile.followers) followers")
        }
        
        return Array(reasons.prefix(3))
    }
    
    private func generateCompatibilityTags(userProfile: Profile, targetProfile: Profile) -> [String] {
        var tags: [String] = []
        
        if userProfile.speciality == targetProfile.speciality {
            tags.append("Same Field")
        }
        
        if abs(userProfile.experienceYears - targetProfile.experienceYears) <= 5 {
            tags.append("Similar Experience")
        } else if userProfile.experienceYears < targetProfile.experienceYears {
            tags.append("Mentor Potential")
        }
        
        if userProfile.hospitalAffiliation == targetProfile.hospitalAffiliation {
            tags.append("Same Hospital")
        }
        
        if targetProfile.verificationLevel != nil {
            tags.append("Verified")
        }
        
        return tags
    }
}

// MARK: - AI Customization Service
class AICustomizationService {
    static let shared = AICustomizationService()
    
    enum RecommendationStyle: String, CaseIterable {
        case specialty = "By Specialty"
        case experience = "By Experience"
        case engagement = "By Engagement"
        case trending = "Trending Now"
        case nearby = "Nearby Doctors"
        case verified = "Verified Only"
    }
    
    struct CustomizationPreferences: Codable {
        var preferredStyle: RecommendationStyle = .specialty
        var preferredSpecialties: [String] = []
        var experienceRange: (min: Int, max: Int) = (0, 60)
        var minimumVerification: VerifiedLevel? = nil
        var includeUnverified: Bool = true
        var sortBy: String = "matchScore" // matchScore, experience, followers, recent
    }
    
    @Published var userPreferences = CustomizationPreferences()
    
    func applyCustomizations(_ preferences: CustomizationPreferences, to profiles: [Profile]) -> [Profile] {
        var filtered = profiles
        
        // Filter by experience range
        filtered = filtered.filter { $0.experienceYears >= preferences.experienceRange.min &&
                                      $0.experienceYears <= preferences.experienceRange.max }
        
        // Filter by specialties
        if !preferences.preferredSpecialties.isEmpty {
            filtered = filtered.filter { preferences.preferredSpecialties.contains($0.speciality) }
        }
        
        // Filter by verification
        if let minLevel = preferences.minimumVerification {
            filtered = filtered.filter { profile in
                guard let level = profile.verificationLevel else { return preferences.includeUnverified }
                return levelRanking(level) >= levelRanking(minLevel)
            }
        }
        
        // Sort
        switch preferences.sortBy {
        case "experience":
            filtered.sort { $0.experienceYears > $1.experienceYears }
        case "followers":
            filtered.sort { $0.followers > $1.followers }
        case "recent":
            filtered.sort { $0.updatedAt > $1.updatedAt }
        default:
            break // Keep matchScore order
        }
        
        return filtered
    }
    
    private func levelRanking(_ level: VerifiedLevel) -> Int {
        switch level {
        case .bronze: return 1
        case .silver: return 2
        case .gold: return 3
        case .platinum: return 4
        }
    }
}
