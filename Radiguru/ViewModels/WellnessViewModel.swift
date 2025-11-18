import Foundation

// MARK: - Wellness Tools Models & ViewModel
struct WellnessScore: Codable {
    let burnoutScore: Double // 0-100
    let stressLevel: String // low, moderate, high
    let sleepQuality: Double
    let workLifeBalance: Double
    let mentalHealthRating: Double
    let lastUpdated: Date
}

class WellnessViewModel: ObservableObject {
    @Published var wellnessScore: WellnessScore?
    @Published var isLoading = false
    @Published var resources: [WellnessResource] = []

    func calculateBurnoutScore() async {
        DispatchQueue.main.async { self.isLoading = true }
        defer { DispatchQueue.main.async { self.isLoading = false } }

        let score = WellnessScore(
            burnoutScore: Double.random(in: 30...70),
            stressLevel: ["low", "moderate", "high"].randomElement() ?? "moderate",
            sleepQuality: Double.random(in: 4...8),
            workLifeBalance: Double.random(in: 3...8),
            mentalHealthRating: Double.random(in: 5...9),
            lastUpdated: Date()
        )

        DispatchQueue.main.async { self.wellnessScore = score }
    }

    func fetchWellnessResources() async {
        DispatchQueue.main.async { self.isLoading = true }
        defer { DispatchQueue.main.async { self.isLoading = false } }

        let resources: [WellnessResource] = [
            WellnessResource(id: "wr1", title: "Meditation Guide", description: "Daily 10-min sessions", link: "https://example.com/meditation"),
            WellnessResource(id: "wr2", title: "Burnout Prevention", description: "Expert-led workshops", link: "https://example.com/burnout"),
            WellnessResource(id: "wr3", title: "Mental Health Support", description: "Counselor directory", link: "https://example.com/counselors")
        ]

        DispatchQueue.main.async { self.resources = resources }
    }
}

struct WellnessResource: Identifiable, Codable {
    let id: String
    let title: String
    let description: String
    let link: String
}
