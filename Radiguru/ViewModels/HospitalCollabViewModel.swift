import SwiftUI

// MARK: - Hospital Collab ViewModel
class HospitalCollabViewModel: ObservableObject {
    @Published var hospitals: [Hospital] = []
    @Published var activeGroups: [HospitalGroup] = []
    @Published var sharedFeed: [SharedFeedItem] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil

    func fetchHospitals() async {
        DispatchQueue.main.async { self.isLoading = true }
        defer { DispatchQueue.main.async { self.isLoading = false } }
        // Mock: fetch hospitals from server
        let mock: [Hospital] = [
            Hospital(id: "h1", name: "City Medical Center", city: "New York", state: "NY", country: "USA",
                     specialities: ["Cardiology", "Neurology"], memberCount: 250, createdAt: Date(), isVerified: true),
            Hospital(id: "h2", name: "Metro Hospital", city: "Los Angeles", state: "CA", country: "USA",
                     specialities: ["Oncology", "Surgery"], memberCount: 180, createdAt: Date(), isVerified: true)
        ]
        DispatchQueue.main.async { self.hospitals = mock }
    }

    func createGroup(hospitalId: String, name: String, description: String) async {
        DispatchQueue.main.async { self.isLoading = true }
        defer { DispatchQueue.main.async { self.isLoading = false } }
        let group = HospitalGroup(id: UUID().uuidString, hospitalId: hospitalId, name: name, description: description,
                                 memberIds: [], caseIds: [], createdAt: Date(), updatedAt: Date())
        DispatchQueue.main.async { self.activeGroups.append(group) }
    }

    func fetchSharedFeed(hospitalId: String) async {
        DispatchQueue.main.async { self.isLoading = true }
        defer { DispatchQueue.main.async { self.isLoading = false } }
        let mock: [SharedFeedItem] = [
            SharedFeedItem(id: "s1", caseId: "c1", hospitalId: hospitalId, authorId: "doc1",
                          title: "Rare Cardiac Case", summary: "Complex cardiac intervention", tags: ["cardiology"], likes: 42, comments: 8, createdAt: Date())
        ]
        DispatchQueue.main.async { self.sharedFeed = mock }
    }
}
