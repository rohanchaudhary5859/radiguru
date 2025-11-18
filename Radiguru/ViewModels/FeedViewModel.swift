import SwiftUI
import Combine

class FeedViewModel: ObservableObject {
    @Published var posts: [Post] = []
    @Published var stories: [Story] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var hasMorePosts = true
    
    init() {
        loadInitialFeed()
    }
    
    func loadInitialFeed() {
        isLoading = true
        // TODO: Fetch from API
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.posts = Self.mockPosts()
            self.stories = Self.mockStories()
            self.isLoading = false
        }
    }
    
    func loadMorePosts() {
        guard hasMorePosts else { return }
        // TODO: Pagination logic
    }
    
    func likePost(_ postId: String) async {
        if let index = posts.firstIndex(where: { $0.id == postId }) {
            DispatchQueue.main.async {
                self.posts[index].isLikedByCurrentUser.toggle()
                self.posts[index].likesCount += self.posts[index].isLikedByCurrentUser ? 1 : -1
            }
        }
    }
    
    func savePost(_ postId: String) async {
        if let index = posts.firstIndex(where: { $0.id == postId }) {
            DispatchQueue.main.async {
                self.posts[index].isSavedByCurrentUser.toggle()
            }
        }
    }
    
    func deletePost(_ postId: String) async {
        DispatchQueue.main.async {
            self.posts.removeAll { $0.id == postId }
        }
    }
    
    static func mockPosts() -> [Post] {
        return [
            Post(
                id: "post_001",
                doctorId: "doc_001",
                doctor: Doctor(
                    id: "doc_001",
                    fullName: "Dr. Sarah Johnson",
                    email: "sarah@radiguru.com",
                    phone: "+1234567890",
                    medicalRegistrationNumber: "MRN123456",
                    speciality: "Cardiology",
                    hospital: "City Medical Center",
                    profileImageURL: nil,
                    bio: "Cardiac specialist",
                    isVerified: true,
                    degrees: ["MD", "MRCP"],
                    followerCount: 1250,
                    followingCount: 340,
                    postCount: 145,
                    profileLink: nil,
                    isActivityStatusEnabled: true,
                    isOnline: true,
                    lastSeenAt: Date(),
                    createdAt: Date(),
                    updatedAt: Date()
                ),
                caption: "Successful cardiac intervention case",
                images: [
                    PostImage(id: "img_001", imageURL: "", blurHash: nil, isMedicalSensitive: true, isBlurred: false)
                ],
                location: "City Medical Center, NYC",
                tags: ["cardiology", "intervention"],
                hashtags: ["#CardiacCase", "#MedicalEducation"],
                caseDetails: CaseDetails(
                    symptoms: "Chest pain, shortness of breath",
                    diagnosis: "Acute Coronary Syndrome",
                    procedureUsed: "PCI with stent placement",
                    outcome: "Successful, patient stable",
                    caseType: .procedure,
                    relatedOrgans: ["Heart", "Coronary Arteries"]
                ),
                likesCount: 342,
                commentsCount: 28,
                sharesCount: 15,
                isLikedByCurrentUser: false,
                isSavedByCurrentUser: false,
                commentsEnabled: true,
                likesVisible: true,
                createdAt: Date(timeIntervalSinceNow: -3600),
                updatedAt: Date(timeIntervalSinceNow: -3600)
            )
        ]
    }
    
    static func mockStories() -> [Story] {
        return [
            Story(
                id: "story_001",
                doctorId: "doc_002",
                doctor: Doctor(
                    id: "doc_002",
                    fullName: "Dr. Michael Chen",
                    email: "michael@radiguru.com",
                    phone: "+1987654321",
                    medicalRegistrationNumber: "MRN654321",
                    speciality: "Neurology",
                    hospital: "Metro Hospital",
                    profileImageURL: nil,
                    bio: "Neurologist",
                    isVerified: true,
                    degrees: ["MD", "PhD"],
                    followerCount: 890,
                    followingCount: 250,
                    postCount: 98,
                    profileLink: nil,
                    isActivityStatusEnabled: true,
                    isOnline: true,
                    lastSeenAt: Date(),
                    createdAt: Date(),
                    updatedAt: Date()
                ),
                content: .text(text: "New research findings!", backgroundColor: "#1A73E8", textColor: "#FFFFFF"),
                storyType: .text,
                viewedBy: [],
                reactions: [:],
                expiresAt: Date(timeIntervalSinceNow: 86400),
                createdAt: Date()
            )
        ]
    }
}
