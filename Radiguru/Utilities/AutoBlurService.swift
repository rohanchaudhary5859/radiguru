import Foundation
import CoreGraphics

/// Placeholder service for detecting faces/body and returning regions to blur.
/// Replace with real ML model (Vision / CoreML) integration in Phase 2.
public final class AutoBlurService {
    public static let shared = AutoBlurService()
    private init() {}

    /// Detect regions that should be blurred. Returns normalized rectangles in [0..1] coordinates for each media id.
    public func detectSensitiveRegions(forMedia mediaData: Data) async throws -> [CGRect] {
        // Mock: return an empty array (no detection) or a sample rect for testing
        try await Task.sleep(nanoseconds: 200_000_000)
        return [CGRect(x: 0.1, y: 0.1, width: 0.3, height: 0.3)]
    }
}
