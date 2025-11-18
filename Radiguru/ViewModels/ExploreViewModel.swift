import SwiftUI
import Combine

class ExploreViewModel: ObservableObject {
    @Published var trendingCases: [Post] = []
    @Published var categories: [Category] = []
    @Published var suggestedDoctors: [Doctor] = []
    @Published var searchResults: [Post] = []
    @Published var isLoading = false
    @Published var searchQuery = ""
    
    init() {
        loadExploreData()
    }
    
    func loadExploreData() {
        isLoading = true
        // TODO: API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            self.trendingCases = FeedViewModel.mockPosts()
            self.categories = Self.mockCategories()
            self.isLoading = false
        }
    }
    
    func search(query: String) async {
        DispatchQueue.main.async { self.isLoading = true }
        // TODO: API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.isLoading = false
        }
    }
    
    static func mockCategories() -> [Category] {
        return [
            Category(id: "cat_001", name: "Cardiology", icon: "❤️", postCount: 1250),
            Category(id: "cat_002", name: "Dermatology", icon: "🩹", postCount: 890),
            Category(id: "cat_003", name: "Neurology", icon: "🧠", postCount: 756),
            Category(id: "cat_004", name: "Orthopedics", icon: "🦴", postCount: 654)
        ]
    }
}

struct Category: Identifiable, Codable {
    let id: String
    let name: String
    let icon: String
    let postCount: Int
}
