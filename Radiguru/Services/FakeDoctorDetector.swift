import Foundation

// MARK: - Fake Doctor Detector
class FakeDoctorDetector {
    static let shared = FakeDoctorDetector()

    func analyzeProfileImages(_ images: [UIImage]) -> DetectionResult {
        // Mock: use CoreML or Vision framework to detect AI-generated images
        let riskScore = Double.random(in: 0...1)
        let isAIGenerated = riskScore > 0.7
        
        return DetectionResult(
            isLikelyFake: isAIGenerated,
            confidenceScore: riskScore,
            flags: isAIGenerated ? ["Potential AI Generation", "Unnatural Lighting"] : [],
            recommendation: isAIGenerated ? "Review with manual verification" : "Approved"
        )
    }

    func verifyLicenseDocument(_ document: Data) -> LicenseVerificationResult {
        // Mock: OCR and validation
        let isValid = Bool.random()
        return LicenseVerificationResult(
            isValid: isValid,
            licenseNumber: "LIC123456",
            expiryDate: Date().addingTimeInterval(365 * 24 * 3600),
            verificationStatus: isValid ? "verified" : "pending_review"
        )
    }

    func checkIdentityMismatch(profileImage: UIImage, licenseImage: UIImage) -> MismatchResult {
        // Mock: facial recognition comparison
        let similarityScore = Double.random(in: 0...1)
        return MismatchResult(
            matchScore: similarityScore,
            isMismatch: similarityScore < 0.6,
            recommendation: similarityScore < 0.6 ? "Request additional verification" : "No mismatch detected"
        )
    }
}

struct DetectionResult: Codable {
    let isLikelyFake: Bool
    let confidenceScore: Double
    let flags: [String]
    let recommendation: String
}

struct LicenseVerificationResult: Codable {
    let isValid: Bool
    let licenseNumber: String
    let expiryDate: Date
    let verificationStatus: String
}

struct MismatchResult: Codable {
    let matchScore: Double
    let isMismatch: Bool
    let recommendation: String
}
