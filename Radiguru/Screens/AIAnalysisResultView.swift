import SwiftUI

struct AIAnalysisResultView: View {
    let analysis: [String: Any]

    var body: some View {
        VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
            Text("AI Analysis")
                .font(RadiGuruTypography.title3)
                .foregroundColor(RadiGuruColors.primary)

            if let detected = analysis["detectedDiseases"] as? [Any] {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Detected")
                        .font(RadiGuruTypography.caption1)
                    ForEach(Array(detected.enumerated()), id: \.(offset)) { idx, item in
                        Text("• \(String(describing: item))")
                            .font(RadiGuruTypography.caption2)
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(RadiGuruRadius.md)
                .overlay(RoundedRectangle(cornerRadius: RadiGuruRadius.md).stroke(RadiGuruColors.border, lineWidth: 1))
            }

            if let treatments = analysis["treatmentSuggestions"] as? [Any] {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Treatment Suggestions")
                        .font(RadiGuruTypography.caption1)
                    ForEach(Array(treatments.enumerated()), id: \.(offset)) { idx, item in
                        Text("• \(String(describing: item))")
                            .font(RadiGuruTypography.caption2)
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(RadiGuruRadius.md)
                .overlay(RoundedRectangle(cornerRadius: RadiGuruRadius.md).stroke(RadiGuruColors.border, lineWidth: 1))
            }

            if let risk = analysis["riskLevel"] as? String {
                HStack {
                    Text("Risk Level:")
                        .font(RadiGuruTypography.caption1)
                    Text(risk.capitalized)
                        .font(RadiGuruTypography.caption2)
                        .foregroundColor(.orange)
                }
                .padding(.top, RadiGuruSpacing.sm)
            }
        }
        .padding(RadiGuruSpacing.md)
        .background(RadiGuruColors.secondary)
        .cornerRadius(RadiGuruRadius.lg)
    }
}

#Preview {
    AIAnalysisResultView(analysis: ["detectedDiseases": ["Pneumonia"], "treatmentSuggestions": ["Antibiotics"], "riskLevel": "moderate"]) }
