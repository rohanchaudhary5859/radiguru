import Foundation

// MARK: - Search Filters & Advanced Search
struct CaseSearchFilters: Codable {
    var symptoms: [String] = []
    var diagnoses: [String] = []
    var ageGroup: String = ""
    var bodyPart: String = ""
    var medications: [String] = []
    var procedures: [String] = []
    var speciality: String = ""
    var dateRange: (Date, Date)? = nil
    var verificationLevel: String? = nil
}

class SearchViewModel: ObservableObject {
    @Published var searchResults: [MedicalCase] = []
    @Published var isSearching = false
    @Published var filters = CaseSearchFilters()

    func search(query: String, filters: CaseSearchFilters) async {
        DispatchQueue.main.async { self.isSearching = true }
        defer { DispatchQueue.main.async { self.isSearching = false } }

        // Mock: search and filter cases
        let mockResults: [MedicalCase] = [
            MedicalCase(id: "case1", title: "Cardiac Case", summary: "Complex intervention",
                       authorId: "doc1", symptoms: ["chest pain"], diagnosis: "MI", tags: ["cardiology"]),
            MedicalCase(id: "case2", title: "Neurological Case", summary: "Stroke management",
                       authorId: "doc2", symptoms: ["weakness", "speech"], diagnosis: "Stroke", tags: ["neurology"])
        ]

        DispatchQueue.main.async { self.searchResults = mockResults }
    }

    func applyFilters(_ newFilters: CaseSearchFilters) async {
        self.filters = newFilters
        await search(query: "", filters: newFilters)
    }
}
