import SwiftUI

// MARK: - Enhanced Search ViewModel
class EnhancedSearchViewModel: ObservableObject {
    @Published var searchResults: [Profile] = []
    @Published var recommendations: [ProfileRecommendationEngine.RecommendedProfile] = []
    @Published var customizationPreferences = AICustomizationService.CustomizationPreferences()
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    
    private let engine = ProfileRecommendationEngine.shared
    private let customizationService = AICustomizationService.shared
    
    // Mock profiles for demonstration
    private let mockProfiles: [Profile] = [
        Profile(
            id: "p1",
            username: "dr_sharma",
            fullName: "Dr. Rajesh Sharma",
            bio: "Cardiologist | Minimally Invasive Procedures",
            profileImage: nil,
            coverImage: nil,
            speciality: "Cardiology",
            experienceYears: 12,
            qualifications: ["MD", "DM Cardiology"],
            hospitalAffiliation: "City Medical Center",
            availabilityStatus: "available",
            contactNumber: "+1-555-0123",
            email: "rajesh@medical.com",
            website: "www.drsharma.com",
            socialLinks: [:],
            followers: 5200,
            following: 340,
            postsCount: 120,
            reelsCount: 45,
            casesCount: 87,
            verificationLevel: .gold,
            badges: [],
            createdAt: Date(),
            updatedAt: Date(),
            isPrivate: false,
            blockedUsers: []
        ),
        Profile(
            id: "p2",
            username: "dr_patel",
            fullName: "Dr. Priya Patel",
            bio: "Neurosurgeon | Research & Education",
            profileImage: nil,
            coverImage: nil,
            speciality: "Neurology",
            experienceYears: 15,
            qualifications: ["MS", "MCh Neurosurgery"],
            hospitalAffiliation: "Advanced Neuro Institute",
            availabilityStatus: "busy",
            contactNumber: "+1-555-0124",
            email: "priya@neuro.com",
            website: nil,
            socialLinks: [:],
            followers: 8900,
            following: 250,
            postsCount: 156,
            reelsCount: 62,
            casesCount: 143,
            verificationLevel: .platinum,
            badges: [],
            createdAt: Date(),
            updatedAt: Date(),
            isPrivate: false,
            blockedUsers: []
        ),
        Profile(
            id: "p3",
            username: "dr_menon",
            fullName: "Dr. Vikram Menon",
            bio: "Orthopedic Surgeon | Sports Medicine",
            profileImage: nil,
            coverImage: nil,
            speciality: "Orthopedics",
            experienceYears: 10,
            qualifications: ["MS Orthopedics"],
            hospitalAffiliation: "Sports Care Hospital",
            availabilityStatus: "available",
            contactNumber: "+1-555-0125",
            email: "vikram@ortho.com",
            website: "www.drvikram.com",
            socialLinks: [:],
            followers: 3400,
            following: 420,
            postsCount: 89,
            reelsCount: 34,
            casesCount: 56,
            verificationLevel: .silver,
            badges: [],
            createdAt: Date(),
            updatedAt: Date(),
            isPrivate: false,
            blockedUsers: []
        ),
        Profile(
            id: "p4",
            username: "dr_gupta",
            fullName: "Dr. Anil Gupta",
            bio: "General Surgeon | Laparoscopic Surgery Specialist",
            profileImage: nil,
            coverImage: nil,
            speciality: "General Surgery",
            experienceYears: 18,
            qualifications: ["MS General Surgery", "FACS"],
            hospitalAffiliation: "Metro Hospital",
            availabilityStatus: "available",
            contactNumber: "+1-555-0126",
            email: "anil@surgery.com",
            website: nil,
            socialLinks: [:],
            followers: 6700,
            following: 280,
            postsCount: 210,
            reelsCount: 78,
            casesCount: 195,
            verificationLevel: .platinum,
            badges: [],
            createdAt: Date(),
            updatedAt: Date(),
            isPrivate: false,
            blockedUsers: []
        ),
        Profile(
            id: "p5",
            username: "dr_singh",
            fullName: "Dr. Simran Singh",
            bio: "Pediatrician | Child Development Specialist",
            profileImage: nil,
            coverImage: nil,
            speciality: "Pediatrics",
            experienceYears: 8,
            qualifications: ["MD Pediatrics"],
            hospitalAffiliation: "Children's Hospital",
            availabilityStatus: "available",
            contactNumber: "+1-555-0127",
            email: "simran@pediatrics.com",
            website: "www.drsinghpeds.com",
            socialLinks: [:],
            followers: 4200,
            following: 380,
            postsCount: 98,
            reelsCount: 41,
            casesCount: 72,
            verificationLevel: .gold,
            badges: [],
            createdAt: Date(),
            updatedAt: Date(),
            isPrivate: false,
            blockedUsers: []
        )
    ]
    
    func search(query: String) async {
        DispatchQueue.main.async { self.isLoading = true }
        defer { DispatchQueue.main.async { self.isLoading = false } }
        
        let filtered = mockProfiles.filter { profile in
            query.isEmpty ||
            profile.username.localizedCaseInsensitiveContains(query) ||
            profile.fullName.localizedCaseInsensitiveContains(query) ||
            profile.speciality.localizedCaseInsensitiveContains(query) ||
            profile.qualifications.contains { $0.localizedCaseInsensitiveContains(query) }
        }
        
        DispatchQueue.main.async { self.searchResults = filtered }
    }
    
    func generateRecommendations() async {
        DispatchQueue.main.async { self.isLoading = true }
        defer { DispatchQueue.main.async { self.isLoading = false } }
        
        // Mock current user (in real app, fetch from API)
        let currentUser = mockProfiles[0]
        
        let recs = engine.generateRecommendations(for: currentUser, from: mockProfiles)
        DispatchQueue.main.async { self.recommendations = recs }
    }
    
    func applyFilters() async {
        DispatchQueue.main.async { self.isLoading = true }
        defer { DispatchQueue.main.async { self.isLoading = false } }
        
        let filtered = customizationService.applyCustomizations(customizationPreferences, to: mockProfiles)
        DispatchQueue.main.async {
            self.searchResults = filtered
            self.recommendations = []
        }
    }
    
    func onAppear() async {
        await generateRecommendations()
    }
}
