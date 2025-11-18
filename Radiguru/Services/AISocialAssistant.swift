import Foundation

public struct AISocialRecommendation: Codable {
    public let bestPostTimes: [Date]
    public let suggestedCaption: String
    public let suggestedHashtags: [String]
    public let suggestedStories: [String]
}

public struct AutoReplyConfig: Codable {
    public var enabled: Bool
    public var personality: String // e.g. "professional", "friendly", "concise"
    public var templates: [String]
}

public final class AISocialAssistant {
    public static let shared = AISocialAssistant()
    private init() {}

    /// Suggest best post times based on mocked audience behavior and generate caption/hashtags.
    public func suggestForCase(_ medicalCase: MedicalCase, audienceProfile: [String:Any]? = nil) async throws -> AISocialRecommendation {
        // Simulated async processing delay
        try await Task.sleep(nanoseconds: 350_000_000)

        // Mocked suggestion logic: simple templates
        let caption = "Case highlight: \(medicalCase.title) — Key findings: \(medicalCase.diagnosis.joined(separator: ", "))"
        let hashtags = ["#MedEd", "#CaseStudy", "#\(medicalCase.template.rawValue.capitalized)"]

        // Best times: now + 1h, +24h - mocked
        let now = Date()
        let times = [Calendar.current.date(byAdding: .hour, value: 1, to: now)!, Calendar.current.date(byAdding: .hour, value: 24, to: now)!]

        let stories = ["Quick summary: \(medicalCase.summary.prefix(140))...", "Swipe up for full case"]

        return AISocialRecommendation(bestPostTimes: times, suggestedCaption: caption, suggestedHashtags: hashtags, suggestedStories: stories)
    }

    /// Simple hashtag generator from tags and diagnosis
    public func generateHashtags(fromCase c: MedicalCase) -> [String] {
        var set = Set<String>()
        for t in c.tags { set.insert("#\(t.replacingOccurrences(of: " ", with: ""))") }
        for d in c.diagnosis.prefix(3) { set.insert("#\(d.replacingOccurrences(of: " ", with: ""))") }
        return Array(set)
    }

    /// Spam/hate protection check (mock): returns true if content seems safe
    public func checkForAbuse(_ text: String) -> Bool {
        let lower = text.lowercased()
        if lower.contains("kill") || lower.contains("hate") { return false }
        return true
    }

    /// Auto-reply engine (mock) - applies template selection to incoming DM
    public func autoReply(to message: String, with config: AutoReplyConfig) -> String {
        guard config.enabled, let template = config.templates.first else { return "" }
        // Very simple personality switch
        switch config.personality {
        case "professional": return "Thank you for your message. \(template)"
        case "friendly": return "Hi! Thanks for reaching out 😊 \(template)"
        default: return template
        }
    }
}
