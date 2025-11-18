import SwiftUI
import Combine

class AuthViewModel: ObservableObject {
    @Published var currentUser: Doctor?
    @Published var isAuthenticated = false
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var authToken: String?
    
    // Login
    func login(emailOrPhone: String, password: String) async {
        DispatchQueue.main.async {
            self.isLoading = true
            self.errorMessage = nil
        }
        
        let request = LoginRequest(emailOrPhone: emailOrPhone, password: password)
        
        // TODO: Make API call to backend
        // For now, simulate with mock data
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.isLoading = false
            self.isAuthenticated = true
            self.currentUser = Doctor(
                id: "doc_001",
                fullName: "Dr. Sarah Johnson",
                email: "sarah@radiguru.com",
                phone: "+1234567890",
                medicalRegistrationNumber: "MRN123456",
                speciality: "Cardiology",
                hospital: "City Medical Center",
                profileImageURL: nil,
                bio: "Passionate about cardiac care",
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
            )
        }
    }
    
    // Signup
    func signup(request: SignupRequest) async {
        DispatchQueue.main.async {
            self.isLoading = true
            self.errorMessage = nil
        }
        
        // TODO: Make API call to backend
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.isLoading = false
            // Show verification pending screen
        }
    }
    
    // Logout
    func logout() {
        isAuthenticated = false
        currentUser = nil
        authToken = nil
    }
    
    // Forgot Password
    func requestPasswordReset(emailOrPhone: String) async {
        DispatchQueue.main.async { self.isLoading = true }
        // TODO: API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.isLoading = false
        }
    }
    
    // Verify OTP
    func verifyOTP(code: String) async {
        DispatchQueue.main.async { self.isLoading = true }
        // TODO: API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.isLoading = false
        }
    }
    
    // Update Profile
    func updateProfile(_ doctor: Doctor) async {
        DispatchQueue.main.async {
            self.currentUser = doctor
        }
    }
}
