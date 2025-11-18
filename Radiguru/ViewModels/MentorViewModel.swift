import SwiftUI

// MARK: - Mentor Mode ViewModel
class MentorViewModel: ObservableObject {
    @Published var mentorGroups: [MentorGroup] = []
    @Published var isLoading = false

    func createGroup(name: String, description: String, maxMembers: Int) async {
        DispatchQueue.main.async { self.isLoading = true }
        defer { DispatchQueue.main.async { self.isLoading = false } }

        let group = MentorGroup(
            id: UUID().uuidString,
            name: name,
            description: description,
            mentorId: "current_user",
            members: [],
            maxMembers: maxMembers,
            createdAt: Date()
        )

        DispatchQueue.main.async { self.mentorGroups.append(group) }
    }

    func fetchGroups() async {
        DispatchQueue.main.async { self.isLoading = true }
        defer { DispatchQueue.main.async { self.isLoading = false } }

        // Mock: fetch mentor groups
        let mockGroups: [MentorGroup] = [
            MentorGroup(id: "g1", name: "Cardiology Mentorship", description: "Learn advanced cardiac cases",
                       mentorId: "dr1", members: ["user1", "user2"], maxMembers: 10, createdAt: Date())
        ]

        DispatchQueue.main.async { self.mentorGroups = mockGroups }
    }

    func joinGroup(_ groupId: String) async {
        // Mock: add current user to group
    }

    func leaveGroup(_ groupId: String) async {
        // Mock: remove current user from group
    }
}

struct MentorGroup: Identifiable, Codable {
    let id: String
    let name: String
    let description: String
    let mentorId: String
    let members: [String]
    let maxMembers: Int
    let createdAt: Date
}
