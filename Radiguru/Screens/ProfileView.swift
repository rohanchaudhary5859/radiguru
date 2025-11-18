import SwiftUI

// MARK: - Profile View
struct ProfileView: View {
    @StateObject private var viewModel = ProfileViewModel()
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var selectedTab = 0
    @State private var showSettings = false
    
    var body: some View {
        NavigationView {
            ZStack {
                RadiGuruColors.background.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header with Settings
                    HStack {
                        Text("Profile")
                            .font(RadiGuruTypography.title2)
                            .foregroundColor(RadiGuruColors.primary)
                        
                        Spacer()
                        
                        NavigationLink(destination: SettingsView()) {
                            Image(systemName: "gearshape.fill")
                                .foregroundColor(RadiGuruColors.primary)
                        }
                    }
                    .padding(RadiGuruSpacing.lg)
                    .background(Color.white)
                    .shadow(color: RadiGuruColors.border, radius: 2)
                    
                    ScrollView {
                        VStack(spacing: RadiGuruSpacing.lg) {
                            if let doctor = authViewModel.currentUser {
                                // Profile Header
                                VStack(spacing: RadiGuruSpacing.lg) {
                                    // Profile Photo
                                    Circle()
                                        .fill(RadiGuruColors.primary)
                                        .frame(width: 80, height: 80)
                                    
                                    // Profile Info
                                    VStack(spacing: RadiGuruSpacing.sm) {
                                        HStack(spacing: RadiGuruSpacing.sm) {
                                            Text(doctor.fullName)
                                                .font(RadiGuruTypography.title2)
                                                .foregroundColor(RadiGuruColors.primary)
                                            
                                            if doctor.isVerified {
                                                Image(systemName: "checkmark.seal.fill")
                                                    .font(.system(size: 16))
                                                    .foregroundColor(RadiGuruColors.primary)
                                            }
                                        }
                                        
                                        Text(doctor.speciality)
                                            .font(RadiGuruTypography.headline)
                                            .foregroundColor(RadiGuruColors.accent)
                                        
                                        Text(doctor.hospital)
                                            .font(RadiGuruTypography.body)
                                            .foregroundColor(.gray)
                                        
                                        if !doctor.bio.isEmpty {
                                            Text(doctor.bio)
                                                .font(RadiGuruTypography.body)
                                                .foregroundColor(.black)
                                                .multilineTextAlignment(.center)
                                        }
                                    }
                                    
                                    // Stats
                                    HStack(spacing: 0) {
                                        VStack(spacing: RadiGuruSpacing.sm) {
                                            Text("\(doctor.postCount)")
                                                .font(RadiGuruTypography.headline)
                                                .foregroundColor(RadiGuruColors.primary)
                                            Text("Posts")
                                                .font(RadiGuruTypography.caption1)
                                                .foregroundColor(RadiGuruColors.accent)
                                        }
                                        .frame(maxWidth: .infinity)
                                        
                                        Divider()
                                            .frame(height: 40)
                                        
                                        VStack(spacing: RadiGuruSpacing.sm) {
                                            Text("\(doctor.followerCount)")
                                                .font(RadiGuruTypography.headline)
                                                .foregroundColor(RadiGuruColors.primary)
                                            Text("Followers")
                                                .font(RadiGuruTypography.caption1)
                                                .foregroundColor(RadiGuruColors.accent)
                                        }
                                        .frame(maxWidth: .infinity)
                                        
                                        Divider()
                                            .frame(height: 40)
                                        
                                        VStack(spacing: RadiGuruSpacing.sm) {
                                            Text("\(doctor.followingCount)")
                                                .font(RadiGuruTypography.headline)
                                                .foregroundColor(RadiGuruColors.primary)
                                            Text("Following")
                                                .font(RadiGuruTypography.caption1)
                                                .foregroundColor(RadiGuruColors.accent)
                                        }
                                        .frame(maxWidth: .infinity)
                                    }
                                    .padding(RadiGuruSpacing.lg)
                                    .background(Color.white)
                                    .cornerRadius(RadiGuruRadius.lg)
                                    
                                    // Action Buttons
                                    HStack(spacing: RadiGuruSpacing.md) {
                                        NavigationLink(destination: EditProfileView()) {
                                            Text("Edit Profile")
                                                .frame(maxWidth: .infinity)
                                                .padding(RadiGuruSpacing.md)
                                                .background(RadiGuruColors.primary)
                                                .foregroundColor(.white)
                                                .cornerRadius(RadiGuruRadius.md)
                                                .font(RadiGuruTypography.headline)
                                        }
                                        
                                        Button(action: {}) {
                                            Text("Share Profile")
                                                .frame(maxWidth: .infinity)
                                                .padding(RadiGuruSpacing.md)
                                                .background(RadiGuruColors.secondary)
                                                .foregroundColor(RadiGuruColors.primary)
                                                .cornerRadius(RadiGuruRadius.md)
                                                .font(RadiGuruTypography.headline)
                                                .overlay(
                                                    RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                                                        .stroke(RadiGuruColors.primary, lineWidth: 1)
                                                )
                                        }
                                    }
                                }
                                .padding(RadiGuruSpacing.lg)
                                .background(Color.white)
                                .cornerRadius(RadiGuruRadius.lg)
                                
                                // Tab Selector
                                HStack(spacing: 0) {
                                    ForEach(["Posts", "Reels", "Saved"], id: \.self) { tab in
                                        Button(action: { selectedTab = ["Posts", "Reels", "Saved"].firstIndex(of: tab) ?? 0 }) {
                                            VStack(spacing: RadiGuruSpacing.xs) {
                                                Text(tab)
                                                    .font(RadiGuruTypography.headline)
                                                    .foregroundColor(selectedTab == ["Posts", "Reels", "Saved"].firstIndex(of: tab) ? RadiGuruColors.primary : RadiGuruColors.accent)
                                                
                                                if selectedTab == ["Posts", "Reels", "Saved"].firstIndex(of: tab) {
                                                    Rectangle()
                                                        .fill(RadiGuruColors.primary)
                                                        .frame(height: 2)
                                                }
                                            }
                                            .frame(maxWidth: .infinity)
                                            .padding(.vertical, RadiGuruSpacing.md)
                                        }
                                    }
                                }
                                .background(Color.white)
                                .shadow(color: RadiGuruColors.border, radius: 2)
                                
                                // Tab Content
                                if selectedTab == 0 {
                                    LazyVGrid(columns: [GridItem(), GridItem(), GridItem()], spacing: RadiGuruSpacing.md) {
                                        ForEach(viewModel.posts) { post in
                                            Rectangle()
                                                .fill(RadiGuruColors.secondary)
                                                .aspectRatio(1, contentMode: .fit)
                                                .cornerRadius(RadiGuruRadius.md)
                                                .overlay(
                                                    Image(systemName: "photo.fill")
                                                        .foregroundColor(RadiGuruColors.accent)
                                                )
                                        }
                                    }
                                    .padding(RadiGuruSpacing.lg)
                                } else if selectedTab == 1 {
                                    HStack {
                                        Text("Reels coming soon")
                                            .foregroundColor(RadiGuruColors.accent)
                                    }
                                    .frame(maxWidth: .infinity, minHeight: 200)
                                    .background(Color.white)
                                    .cornerRadius(RadiGuruRadius.lg)
                                    .padding(RadiGuruSpacing.lg)
                                } else {
                                    HStack {
                                        Text("Saved posts")
                                            .foregroundColor(RadiGuruColors.accent)
                                    }
                                    .frame(maxWidth: .infinity, minHeight: 200)
                                    .background(Color.white)
                                    .cornerRadius(RadiGuruRadius.lg)
                                    .padding(RadiGuruSpacing.lg)
                                }
                            }
                        }
                    }
                }
            }
            .navigationBarHidden(true)
        }
        .navigationViewStyle(.stack)
        .onAppear {
            if let userId = authViewModel.currentUser?.id {
                viewModel.loadProfile(doctorId: userId)
            }
        }
    }
}

// MARK: - Edit Profile View
struct EditProfileView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var fullName = ""
    @State private var bio = ""
    @State private var hospital = ""
    
    var body: some View {
        VStack {
            HStack {
                Button(action: { presentationMode.wrappedValue.dismiss() }) {
                    Text("Cancel")
                        .foregroundColor(RadiGuruColors.primary)
                }
                
                Spacer()
                
                Text("Edit Profile")
                    .font(RadiGuruTypography.title3)
                    .foregroundColor(RadiGuruColors.primary)
                
                Spacer()
                
                Button(action: { presentationMode.wrappedValue.dismiss() }) {
                    Text("Save")
                        .foregroundColor(RadiGuruColors.primary)
                        .font(RadiGuruTypography.headline)
                }
            }
            .padding(RadiGuruSpacing.lg)
            
            Spacer()
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(AuthViewModel())
}
