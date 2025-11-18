import SwiftUI
import Combine

class ReelViewModel: ObservableObject {
    @Published var reels: [Reel] = []
    @Published var currentReelIndex = 0
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    init() {
        loadReels()
    }
    
    func loadReels() {
        isLoading = true
        // TODO: API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.reels = Self.mockReels()
            self.isLoading = false
        }
    }
    
    func likeReel(_ reelId: String) async {
        if let index = reels.firstIndex(where: { $0.id == reelId }) {
            DispatchQueue.main.async {
                self.reels[index].isLikedByCurrentUser.toggle()
                self.reels[index].likesCount += self.reels[index].isLikedByCurrentUser ? 1 : -1
            }
        }
    }
    
    func saveReel(_ reelId: String) async {
        if let index = reels.firstIndex(where: { $0.id == reelId }) {
            DispatchQueue.main.async {
                self.reels[index].isSavedByCurrentUser.toggle()
            }
        }
    }
    
    func incrementPlayCount(_ reelId: String) async {
        if let index = reels.firstIndex(where: { $0.id == reelId }) {
            DispatchQueue.main.async {
                self.reels[index].playsCount += 1
            }
        }
    }
    
    static func mockReels() -> [Reel] {
        return [
            Reel(
                id: "reel_001",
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
                videoURL: "",
                thumbnailURL: "",
                caption: "Quick ECG interpretation tip",
                description: "Learn how to identify key patterns in ECG readings",
                tags: ["cardiology", "education", "ecg"],
                hashtags: ["#CardiacEducation", "#MedicalTips"],
                isEducational: true,
                isMedicalSensitive: false,
                likesCount: 1250,
                commentsCount: 145,
                sharesCount: 87,
                playsCount: 5420,
                isLikedByCurrentUser: false,
                isSavedByCurrentUser: false,
                commentsEnabled: true,
                createdAt: Date(timeIntervalSinceNow: -86400)
            )
        ]
    }
}
