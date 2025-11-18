import SwiftUI
import Combine

class ProfileViewModel: ObservableObject {
    @Published var profileDoctor: Doctor?
    @Published var posts: [Post] = []
    @Published var reels: [Reel] = []
    @Published var savedPosts: [Post] = []
    @Published var analytics: Analytics?
    @Published var isLoading = false
    @Published var isFollowing = false
    
    func loadProfile(doctorId: String) {
        isLoading = true
        // TODO: API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            self.profileDoctor = FeedViewModel.mockPosts().first?.doctor
            self.posts = FeedViewModel.mockPosts()
            self.isLoading = false
        }
    }
    
    func toggleFollow() {
        isFollowing.toggle()
    }
    
    func loadAnalytics(doctorId: String) {
        // TODO: API call
    }
}
