import Foundation

// MARK: - Global Feed Filters Manager
struct FeedFilter: Identifiable, Codable {
    let id: String
    let name: String
    let icon: String
}

class GlobalFeedFiltersManager: ObservableObject {
    @Published var activeFilters: [String] = []
    @Published var filteredFeed: [Post] = []

    let availableFilters: [FeedFilter] = [
        FeedFilter(id: "country", name: "By Country", icon: "globe"),
        FeedFilter(id: "specialty", name: "By Specialty", icon: "stethoscope"),
        FeedFilter(id: "hospital", name: "By Hospital", icon: "building.2"),
        FeedFilter(id: "trending", name: "Trending Disease", icon: "chart.line.uptrend.xyaxis"),
        FeedFilter(id: "verified", name: "Verified Doctors", icon: "checkmark.seal.fill")
    ]

    func applyFilter(_ filterId: String) {
        if !activeFilters.contains(filterId) {
            activeFilters.append(filterId)
        }
    }

    func removeFilter(_ filterId: String) {
        activeFilters.removeAll { $0 == filterId }
    }

    func getCountryFeed(_ country: String) -> [Post] {
        // Mock: return country-specific posts
        return []
    }

    func getSpecialtyFeed(_ specialty: String) -> [Post] {
        // Mock: return specialty-specific posts
        return []
    }

    func getTrendingDiseaseFeed() -> [Post] {
        // Mock: return trending disease posts
        return []
    }
}
