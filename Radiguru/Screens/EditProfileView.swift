import SwiftUI
import PhotosUI

// MARK: - Edit Profile View
struct EditProfileView: View {
    @Environment(\.presentationMode) var presentationMode
    @StateObject private var viewModel: EditProfileViewModel
    @State private var showProfileImagePicker = false
    @State private var showCoverImagePicker = false
    @State private var showQualificationSheet = false
    @State private var newQualification = ""
    
    init(profile: Profile) {
        _viewModel = StateObject(wrappedValue: EditProfileViewModel(profile: profile))
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                RadiGuruColors.background.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: RadiGuruSpacing.lg) {
                        // Header
                        HStack {
                            Button(action: { presentationMode.wrappedValue.dismiss() }) {
                                Image(systemName: "xmark")
                                    .foregroundColor(RadiGuruColors.primary)
                            }
                            
                            Text("Edit Profile")
                                .font(RadiGuruTypography.title3)
                                .foregroundColor(RadiGuruColors.primary)
                            
                            Spacer()
                            
                            Button(action: {
                                Task { await viewModel.updateProfile() }
                            }) {
                                Text("Save")
                                    .font(RadiGuruTypography.headline)
                                    .foregroundColor(RadiGuruColors.primary)
                            }
                            .disabled(viewModel.isLoading)
                        }
                        .padding(RadiGuruSpacing.lg)
                        .background(Color.white)
                        .shadow(color: RadiGuruColors.border, radius: 2)
                        
                        VStack(spacing: RadiGuruSpacing.lg) {
                            // Cover Image
                            ZStack(alignment: .topTrailing) {
                                Image(systemName: "photo.fill")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: 150)
                                    .foregroundColor(RadiGuruColors.secondary)
                                    .background(RadiGuruColors.background)
                                    .clipped()
                                
                                if let coverImg = viewModel.selectedCoverImage {
                                    Image(uiImage: coverImg)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(height: 150)
                                        .clipped()
                                }
                                
                                Button(action: { showCoverImagePicker = true }) {
                                    Image(systemName: "pencil.circle.fill")
                                        .font(.system(size: 32))
                                        .foregroundColor(RadiGuruColors.primary)
                                        .background(Circle().fill(Color.white).frame(width: 36, height: 36))
                                }
                                .padding(RadiGuruSpacing.md)
                            }
                            
                            // Profile Image
                            VStack(spacing: RadiGuruSpacing.md) {
                                ZStack(alignment: .bottomTrailing) {
                                    if let profileImg = viewModel.selectedProfileImage {
                                        Image(uiImage: profileImg)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 120, height: 120)
                                            .clipShape(Circle())
                                    } else {
                                        Image(systemName: "person.crop.circle.fill")
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 120, height: 120)
                                            .foregroundColor(RadiGuruColors.secondary)
                                    }
                                    
                                    Button(action: { showProfileImagePicker = true }) {
                                        Image(systemName: "pencil.circle.fill")
                                            .font(.system(size: 28))
                                            .foregroundColor(RadiGuruColors.primary)
                                            .background(Circle().fill(Color.white))
                                    }
                                }
                                .frame(height: 120)
                                
                                Text("Change Profile Picture")
                                    .font(RadiGuruTypography.caption1)
                                    .foregroundColor(RadiGuruColors.accent)
                            }
                            .padding(RadiGuruSpacing.lg)
                            .background(Color.white)
                            .cornerRadius(RadiGuruRadius.lg)
                            
                            // Form Fields
                            VStack(spacing: RadiGuruSpacing.lg) {
                                // Username
                                FormField(
                                    label: "Username",
                                    placeholder: "Enter username",
                                    text: $viewModel.updatedProfile.username.orEmpty,
                                    isValid: viewModel.validateUsername(viewModel.updatedProfile.username ?? "")
                                )
                                
                                // Full Name
                                FormField(
                                    label: "Full Name",
                                    placeholder: "Enter full name",
                                    text: $viewModel.updatedProfile.fullName.orEmpty
                                )
                                
                                // Bio
                                VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                                    Text("Bio")
                                        .font(RadiGuruTypography.caption1)
                                        .foregroundColor(RadiGuruColors.primary)
                                    
                                    TextEditor(text: $viewModel.updatedProfile.bio.orEmpty)
                                        .frame(height: 100)
                                        .padding(RadiGuruSpacing.sm)
                                        .background(Color.white)
                                        .cornerRadius(RadiGuruRadius.md)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                                                .stroke(RadiGuruColors.border, lineWidth: 1)
                                        )
                                }
                                
                                // Speciality
                                VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                                    Text("Speciality")
                                        .font(RadiGuruTypography.caption1)
                                        .foregroundColor(RadiGuruColors.primary)
                                    
                                    Picker("Speciality", selection: $viewModel.updatedProfile.speciality.orEmpty) {
                                        Text("Select Speciality").tag("")
                                        Text("Cardiology").tag("Cardiology")
                                        Text("Neurology").tag("Neurology")
                                        Text("Orthopedics").tag("Orthopedics")
                                        Text("General Surgery").tag("General Surgery")
                                        Text("Pediatrics").tag("Pediatrics")
                                        Text("Dermatology").tag("Dermatology")
                                        Text("Radiology").tag("Radiology")
                                        Text("Oncology").tag("Oncology")
                                    }
                                    .pickerStyle(.navigationLink)
                                    .padding(RadiGuruSpacing.md)
                                    .background(Color.white)
                                    .cornerRadius(RadiGuruRadius.md)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                                            .stroke(RadiGuruColors.border, lineWidth: 1)
                                    )
                                }
                                
                                // Experience Years
                                VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                                    Text("Experience (Years)")
                                        .font(RadiGuruTypography.caption1)
                                        .foregroundColor(RadiGuruColors.primary)
                                    
                                    Stepper(
                                        "Experience: \(viewModel.updatedProfile.experienceYears ?? 0) years",
                                        value: Binding(
                                            get: { viewModel.updatedProfile.experienceYears ?? 0 },
                                            set: { viewModel.updatedProfile.experienceYears = $0 }
                                        ),
                                        in: 0...60
                                    )
                                    .padding(RadiGuruSpacing.md)
                                    .background(Color.white)
                                    .cornerRadius(RadiGuruRadius.md)
                                }
                                
                                // Hospital Affiliation
                                FormField(
                                    label: "Hospital / Clinic",
                                    placeholder: "Enter hospital name",
                                    text: $viewModel.updatedProfile.hospitalAffiliation.orEmpty
                                )
                                
                                // Contact Number
                                FormField(
                                    label: "Contact Number",
                                    placeholder: "+1 (555) 000-0000",
                                    text: $viewModel.updatedProfile.contactNumber.orEmpty
                                )
                                
                                // Email
                                FormField(
                                    label: "Email",
                                    placeholder: "your.email@example.com",
                                    text: $viewModel.updatedProfile.email.orEmpty,
                                    isValid: viewModel.validateEmail(viewModel.updatedProfile.email ?? "")
                                )
                                
                                // Website
                                FormField(
                                    label: "Website (Optional)",
                                    placeholder: "https://yourwebsite.com",
                                    text: $viewModel.updatedProfile.website.orEmpty
                                )
                                
                                // Availability
                                VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                                    Text("Availability Status")
                                        .font(RadiGuruTypography.caption1)
                                        .foregroundColor(RadiGuruColors.primary)
                                    
                                    Picker("Status", selection: $viewModel.updatedProfile.availabilityStatus.orEmpty) {
                                        Text("Available").tag("available")
                                        Text("Busy").tag("busy")
                                        Text("Offline").tag("offline")
                                    }
                                    .pickerStyle(.segmented)
                                    .padding(RadiGuruSpacing.md)
                                }
                                
                                // Qualifications
                                VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                                    HStack {
                                        Text("Qualifications")
                                            .font(RadiGuruTypography.caption1)
                                            .foregroundColor(RadiGuruColors.primary)
                                        
                                        Spacer()
                                        
                                        Button(action: { showQualificationSheet = true }) {
                                            Image(systemName: "plus.circle.fill")
                                                .foregroundColor(RadiGuruColors.primary)
                                        }
                                    }
                                    
                                    VStack(spacing: RadiGuruSpacing.sm) {
                                        ForEach(viewModel.updatedProfile.qualifications ?? [], id: \.) { qual in
                                            HStack {
                                                Text(qual)
                                                    .font(RadiGuruTypography.caption1)
                                                    .foregroundColor(.black)
                                                
                                                Spacer()
                                                
                                                Button(action: {
                                                    viewModel.updatedProfile.qualifications?.removeAll { $0 == qual }
                                                }) {
                                                    Image(systemName: "xmark.circle.fill")
                                                        .foregroundColor(.red)
                                                }
                                            }
                                            .padding(RadiGuruSpacing.sm)
                                            .background(RadiGuruColors.secondary)
                                            .cornerRadius(RadiGuruRadius.sm)
                                        }
                                    }
                                }
                                
                                // Private Account Toggle
                                HStack {
                                    VStack(alignment: .leading, spacing: RadiGuruSpacing.xs) {
                                        Text("Private Account")
                                            .font(RadiGuruTypography.caption1)
                                            .foregroundColor(.black)
                                        Text("Only approved followers can see your content")
                                            .font(RadiGuruTypography.caption2)
                                            .foregroundColor(RadiGuruColors.accent)
                                    }
                                    
                                    Spacer()
                                    
                                    Toggle(isOn: Binding(
                                        get: { viewModel.updatedProfile.isPrivate ?? false },
                                        set: { viewModel.updatedProfile.isPrivate = $0 }
                                    )) {}
                                    .tint(RadiGuruColors.primary)
                                }
                                .padding(RadiGuruSpacing.md)
                                .background(Color.white)
                                .cornerRadius(RadiGuruRadius.md)
                            }
                            .padding(RadiGuruSpacing.lg)
                            .background(Color.white)
                            .cornerRadius(RadiGuruRadius.lg)
                        }
                        .padding(RadiGuruSpacing.lg)
                    }
                }
                
                // Loading State
                if viewModel.isLoading {
                    ProgressView()
                        .scaleEffect(1.5)
                        .background(Color.white.opacity(0.8))
                }
            }
            .sheet(isPresented: $showProfileImagePicker) {
                ImagePicker(images: $viewModel.selectedProfileImage.toArray())
            }
            .sheet(isPresented: $showCoverImagePicker) {
                ImagePicker(images: $viewModel.selectedCoverImage.toArray())
            }
            .alert("Success", isPresented: Binding(
                get: { viewModel.successMessage != nil },
                set: { _ in viewModel.successMessage = nil }
            )) {
                Button("OK") { presentationMode.wrappedValue.dismiss() }
            } message: {
                Text(viewModel.successMessage ?? "")
            }
            .alert("Error", isPresented: Binding(
                get: { viewModel.errorMessage != nil },
                set: { _ in viewModel.errorMessage = nil }
            )) {
                Button("OK") {}
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
            .sheet(isPresented: $showQualificationSheet) {
                VStack(spacing: RadiGuruSpacing.lg) {
                    Text("Add Qualification")
                        .font(RadiGuruTypography.title3)
                    
                    TextField("e.g., MD, MBBS, MS", text: $newQualification)
                        .textFieldStyle(.roundedBorder)
                        .padding()
                    
                    HStack(spacing: RadiGuruSpacing.lg) {
                        Button("Cancel") { showQualificationSheet = false }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(RadiGuruColors.secondary)
                            .foregroundColor(RadiGuruColors.primary)
                            .cornerRadius(RadiGuruRadius.md)
                        
                        Button("Add") {
                            if !newQualification.isEmpty {
                                viewModel.updatedProfile.qualifications?.append(newQualification)
                                newQualification = ""
                                showQualificationSheet = false
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(RadiGuruColors.primary)
                        .foregroundColor(.white)
                        .cornerRadius(RadiGuruRadius.md)
                    }
                    .padding()
                }
                .padding()
            }
        }
        .navigationViewStyle(.stack)
    }
}

// MARK: - FormField Component
struct FormField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var isValid: Bool = true
    
    var body: some View {
        VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
            Text(label)
                .font(RadiGuruTypography.caption1)
                .foregroundColor(RadiGuruColors.primary)
            
            HStack {
                TextField(placeholder, text: $text)
                    .textFieldStyle(.roundedBorder)
                    .frame(height: 44)
                
                if !text.isEmpty && isValid {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                } else if !text.isEmpty && !isValid {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.red)
                }
            }
        }
    }
}

// MARK: - Helper Binding Extensions
extension Optional {
    var orEmpty: Binding<String> {
        Binding<String>(
            get: {
                if let str = self as? String {
                    return str
                }
                return ""
            },
            set: { self = $0 as? Self }
        )
    }
}

extension Optional where Wrapped == UIImage {
    func toArray() -> Binding<[UIImage]> {
        Binding<[UIImage]>(
            get: { self.map { [$0] } ?? [] },
            set: { self = $0.first }
        )
    }
}

#if DEBUG
struct EditProfileView_Previews: PreviewProvider {
    static var previews: some View {
        let mockProfile = Profile(
            id: "p1",
            username: "dr_sharma",
            fullName: "Dr. Rajesh Sharma",
            bio: "Cardiologist | Healthcare Innovator",
            profileImage: nil,
            coverImage: nil,
            speciality: "Cardiology",
            experienceYears: 12,
            qualifications: ["MD", "MBBS"],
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
        )
        EditProfileView(profile: mockProfile)
    }
}
#endif
