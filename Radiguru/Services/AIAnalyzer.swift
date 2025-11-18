import Foundation

public struct AIAnalysisHighlight: Codable {
    public let mediaId: String
    public let description: String
    public let bbox: CGRect? // normalized [0..1] rect (x,y,width,height)
}

public struct AIAnalysisResult: Codable {
    public let detectedDiseases: [String]
    public let diagnosisProbabilities: [String: Double]
    public let highlights: [AIAnalysisHighlight]
    public let treatmentSuggestions: [String]
    public let similarCaseIds: [String]
    public let riskLevel: String
    public let confidence: Double
}

public final class AIAnalyzer {
    public static let shared = AIAnalyzer()
    private init() {}

    /// Analyze a medical case. Currently returns mocked analysis for integration; replace with real AI inference call.
    public func analyze(caseData: MedicalCase, mediaData: [Data]? = nil) async throws -> AIAnalysisResult {
        // Simulate network/processing delay
        try await Task.sleep(nanoseconds: 800_000_000)

        // Mocked logic: look for common keywords in diagnosis or summary
        var detected: [String] = []
        var probs: [String: Double] = [:]

        let lower = (caseData.summary + " " + caseData.diagnosis.joined(separator: " ")) .lowercased()
        if lower.contains("pneumonia") || lower.contains("consolidation") { detected.append("Pneumonia"); probs["Pneumonia"] = 0.88 }
        if lower.contains("fracture") { detected.append("Fracture"); probs["Fracture"] = 0.76 }
        if detected.isEmpty { detected.append("Unspecified") ; probs["Unspecified"] = 0.45 }

        // Highlights: naive: mark first image if present
        var highlights: [AIAnalysisHighlight] = []
        if let firstMedia = caseData.media.first {
            highlights.append(AIAnalysisHighlight(mediaId: firstMedia.id, description: "Potential area of interest: review region marked", bbox: nil))
        }

        let treatments = ["Conservative management", "Antibiotics (empiric)", "Surgical consult if indicated"]
        let similar = ["sample-case-001", "sample-case-002"]

        let risk = probs.sorted { $0.value > $1.value }.first?.key ?? "low"

        return AIAnalysisResult(detectedDiseases: detected, diagnosisProbabilities: probs, highlights: highlights, treatmentSuggestions: treatments, similarCaseIds: similar, riskLevel: risk, confidence: 0.85)
    }
}
