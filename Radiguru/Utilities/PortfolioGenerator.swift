import Foundation
import PDFKit
import UIKit

public final class PortfolioGenerator {
    public static let shared = PortfolioGenerator()
    private init() {}

    /// Generates a basic portfolio PDF for a doctor using provided cases. This is a stub implementation that creates a simple PDF document with text summary for each case.
    /// Replace with richer templating, images, and styling for production.
    public func generatePortfolioPDF(doctorName: String, cases: [MedicalCase]) async throws -> URL {
        let pdf = PDFDocument()
        var pageIndex = 0

        let pageSize = CGSize(width: 612, height: 792) // Letter
        for c in cases {
            // Render a simple attributed string into an image then to PDFPage
            let text = "\n\nRadiGuru Portfolio\nDoctor: \(doctorName)\nCase: \(c.title)\nTemplate: \(c.template.rawValue)\nSummary: \(c.summary)\nDiagnosis: \(c.diagnosis.joined(separator: ", "))\n"
            let attr = NSAttributedString(string: text, attributes: [NSAttributedString.Key.font: UIFont.systemFont(ofSize: 14)])

            UIGraphicsBeginImageContextWithOptions(pageSize, true, 0)
            UIColor.white.set()
            UIRectFill(CGRect(origin: .zero, size: pageSize))
            attr.draw(in: CGRect(x: 40, y: 40, width: pageSize.width - 80, height: pageSize.height - 80))
            let img = UIGraphicsGetImageFromCurrentImageContext()
            UIGraphicsEndImageContext()

            if let uiimg = img, let page = PDFPage(image: uiimg) {
                pdf.insert(page, at: pageIndex)
                pageIndex += 1
            }
        }

        // Save to temp file
        let outURL = FileManager.default.temporaryDirectory.appendingPathComponent("RadiGuru_Portfolio_\(UUID().uuidString).pdf")
        if pdf.pageCount > 0 {
            if pdf.write(to: outURL) {
                return outURL
            }
        }
        throw NSError(domain: "PortfolioGenerator", code: -1, userInfo: [NSLocalizedDescriptionKey: "Failed to generate PDF"]) 
    }
}
