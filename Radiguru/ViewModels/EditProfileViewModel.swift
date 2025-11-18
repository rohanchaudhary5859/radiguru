import SwiftUI

// MARK: - Edit Profile ViewModel
class EditProfileViewModel: ObservableObject {
    @Published var profile: Profile
    @Published var updatedProfile = ProfileUpdate()
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    @Published var successMessage: String? = nil
    @Published var selectedProfileImage: UIImage? = nil
    @Published var selectedCoverImage: UIImage? = nil
    
    init(profile: Profile) {
        self.profile = profile
        // Pre-fill with current data
        self.updatedProfile = ProfileUpdate(
            fullName: profile.fullName,
            username: profile.username,
            bio: profile.bio,
            speciality: profile.speciality,
            experienceYears: profile.experienceYears,
            qualifications: profile.qualifications,
            hospitalAffiliation: profile.hospitalAffiliation,
            availabilityStatus: profile.availabilityStatus,
            contactNumber: profile.contactNumber,
            email: profile.email,
            website: profile.website,
            isPrivate: profile.isPrivate
        )
    }
    
    func updateProfile() async {
        DispatchQueue.main.async { self.isLoading = true }
        defer { DispatchQueue.main.async { self.isLoading = false } }
        
        do {
            // Upload images if selected
            if let profileImg = selectedProfileImage, let jpgData = profileImg.jpegData(compressionQuality: 0.8) {
                updatedProfile.profileImage = jpgData
            }
            if let coverImg = selectedCoverImage, let jpgData = coverImg.jpegData(compressionQuality: 0.8) {
                updatedProfile.coverImage = jpgData
            }
            
            // Call API to update profile
            let response = try await APIClient.shared.updateProfile(profileId: profile.id, update: updatedProfile)
            
            DispatchQueue.main.async {
                self.successMessage = "Profile updated successfully!"
                self.profile = response
                self.selectedProfileImage = nil
                self.selectedCoverImage = nil
            }
        } catch {
            DispatchQueue.main.async {
                self.errorMessage = "Failed to update profile: \(error.localizedDescription)"
            }
        }
    }
    
    func validateUsername(_ username: String) -> Bool {
        let regex = "^[a-zA-Z0-9._]{3,30}$"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: username)
    }
    
    func validateEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        return NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email)
    }
}
