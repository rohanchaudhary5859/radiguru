import SwiftUI

// MARK: - Enhanced Profile Display View
struct EnhancedProfileView: View {
    @StateObject private var viewModel: ProfileViewModel
    @State private var showEditProfile = false
    @State private var selectedTab: String = "posts"
    @State private var showFollowers = false
    @State private var showFollowing = false
    
    let profile: Profile
    
    init(profile: Profile) {
        self.profile = profile
        _viewModel = StateObject(wrappedValue: ProfileViewModel(userId: profile.id))
    }
    
    var body: some View {
        ZStack {
            RadiGuruColors.background.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 0) {
                    // Cover Image
                    ZStack(alignment: .bottom) {
                        Image(systemName: "photo.fill")
                            .resizable()
                            .scaledToFill()
                            .frame(height: 180)
                            .foregroundColor(RadiGuruColors.secondary)
                            .clipped()
                        
                        // Profile Info Card
                        VStack(alignment: .leading, spacing: RadiGuruSpacing.md) {
                            HStack(spacing: RadiGuruSpacing.md) {
                                // Profile Picture
                                Image(systemName: "person.crop.circle.fill")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 80, height: 80)
                                    .clipShape(Circle())
                                    .background(Circle().fill(Color.white))
                                
                                VStack(alignment: .leading, spacing: RadiGuruSpacing.xs) {
                                    HStack(spacing: RadiGuruSpacing.sm) {
                                        Text(profile.username)
                                            .font(RadiGuruTypography.headline)
                                            .foregroundColor(.black)
                                        
                                        if let level = profile.verificationLevel {
                                            Image(systemName: "checkmark.seal.fill")
                                                .foregroundColor(.blue)
                                                .font(.system(size: 14))
                                        }
                                    }
                                    
                                    Text(profile.speciality)
                                        .font(RadiGuruTypography.caption1)
                                        .foregroundColor(RadiGuruColors.accent)
                                    
                                    HStack(spacing: RadiGuruSpacing.sm) {
                                        HStack(spacing: 4) {
                                            Image(systemName: "briefcase.fill")
                                                .font(.system(size: 12))
                                            Text("\(profile.experienceYears)y exp")
                                                .font(RadiGuruTypography.caption2)
                                        }
                                        
                                        HStack(spacing: 4) {
                                            Image(systemName: "location.fill")
                                                .font(.system(size: 12))
                                            Text(profile.hospitalAffiliation ?? "Independent")
                                                .font(RadiGuruTypography.caption2)
                                                .lineLimit(1)
                                        }
                                    }
                                    .foregroundColor(RadiGuruColors.accent)
                                }
                                
                                Spacer()
                            }
                            .padding(RadiGuruSpacing.lg)
                            .background(Color.white)
                            .cornerRadius(RadiGuruRadius.lg)
                        }
                        .padding(RadiGuruSpacing.lg)
                    }
                    
                    // Action Buttons
                    HStack(spacing: RadiGuruSpacing.md) {
                        Button(action: { showEditProfile = true }) {
                            Label("Edit Profile", systemImage: "pencil")
                                .frame(maxWidth: .infinity)
                                .padding(RadiGuruSpacing.md)
                                .background(RadiGuruColors.primary)
                                .foregroundColor(.white)
                                .cornerRadius(RadiGuruRadius.md)
                        }
                        
                        Button(action: {}) {
                            Label("Share", systemImage: "square.and.arrow.up")
                                .frame(maxWidth: .infinity)
                                .padding(RadiGuruSpacing.md)
                                .background(RadiGuruColors.secondary)
                                .foregroundColor(RadiGuruColors.primary)
                                .cornerRadius(RadiGuruRadius.md)
                        }
                        
                        Button(action: {}) {
                            Image(systemName: "ellipsis")
                                .frame(width: 44, height: 44)
                                .background(RadiGuruColors.secondary)
                                .foregroundColor(RadiGuruColors.primary)
                                .cornerRadius(RadiGuruRadius.md)
                        }
                    }
                    .padding(RadiGuruSpacing.lg)
                    
                    // Bio & Details
                    VStack(alignment: .leading, spacing: RadiGuruSpacing.md) {
                        Text(profile.fullName)
                            .font(RadiGuruTypography.headline)
                            .foregroundColor(.black)
                        
                        if !profile.bio.isEmpty {
                            Text(profile.bio)
                                .font(RadiGuruTypography.body)
                                .foregroundColor(.gray)
                        }
                        
                        VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                            if !profile.qualifications.isEmpty {
                                Label(profile.qualifications.joined(separator: ", "), systemImage: "book.fill")
                                    .font(RadiGuruTypography.caption1)
                                    .foregroundColor(RadiGuruColors.accent)
                            }
                            
                            Label(profile.email, systemImage: "envelope.fill")
                                .font(RadiGuruTypography.caption1)
                                .foregroundColor(RadiGuruColors.accent)
                            
                            Label(profile.contactNumber, systemImage: "phone.fill")
                                .font(RadiGuruTypography.caption1)
                                .foregroundColor(RadiGuruColors.accent)
                            
                            HStack(spacing: RadiGuruSpacing.sm) {
                                Circle()
                                    .fill(profile.availabilityStatus == "available" ? Color.green : 
                                          profile.availabilityStatus == "busy" ? Color.orange : Color.gray)
                                    .frame(width: 8, height: 8)
                                
                                Text("Status: \(profile.availabilityStatus.capitalized)")
                                    .font(RadiGuruTypography.caption1)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding(RadiGuruSpacing.lg)
                    .background(Color.white)
                    .cornerRadius(RadiGuruRadius.lg)
                    .margin(RadiGuruSpacing.lg)
                    
                    // Stats
                    HStack(spacing: 0) {
                        StatItem(title: "Posts", value: "\(profile.postsCount)")
                        Divider().frame(height: 40)
                        StatItem(title: "Reels", value: "\(profile.reelsCount)")
                        Divider().frame(height: 40)
                        StatItem(title: "Followers", value: "\(profile.followers)")
                        Divider().frame(height: 40)
                        StatItem(title: "Following", value: "\(profile.following)")
                    }
                    .padding(RadiGuruSpacing.lg)
                    .background(Color.white)
                    .cornerRadius(RadiGuruRadius.lg)
                    .padding(RadiGuruSpacing.lg)
                    
                    // Tabs
                    VStack(spacing: 0) {
                        HStack {
                            TabButton(title: "Posts", isSelected: selectedTab == "posts") {
                                selectedTab = "posts"
                            }
                            TabButton(title: "Reels", isSelected: selectedTab == "reels") {
                                selectedTab = "reels"
                            }
                            TabButton(title: "Cases", isSelected: selectedTab == "cases") {
                                selectedTab = "cases"
                            }
                        }
                        .padding(RadiGuruSpacing.lg)
                        .background(Color.white)
                        
                        // Tab Content
                        if selectedTab == "posts" {
                            PostsGridView()
                        } else if selectedTab == "reels" {
                            ReelsGridView()
                        } else {
                            CasesGridView()
                        }
                    }
                }
            }
        }
        .sheet(isPresented: $showEditProfile) {
            EditProfileView(profile: profile)
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Supporting Components
struct StatItem: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack(spacing: RadiGuruSpacing.xs) {
            Text(value)
                .font(RadiGuruTypography.headline)
                .foregroundColor(RadiGuruColors.primary)
            Text(title)
                .font(RadiGuruTypography.caption2)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
    }
}

struct TabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: RadiGuruSpacing.xs) {
                Text(title)
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(isSelected ? RadiGuruColors.primary : .gray)
                
                if isSelected {
                    Capsule()
                        .fill(RadiGuruColors.primary)
                        .frame(height: 3)
                }
            }
        }
        .frame(maxWidth: .infinity)
    }
}

struct PostsGridView: View {
    var body: some View {
        VStack {
            Text("No posts yet")
                .foregroundColor(.gray)
                .padding()
        }
        .frame(maxWidth: .infinity)
        .padding(RadiGuruSpacing.lg)
    }
}

struct ReelsGridView: View {
    var body: some View {
        VStack {
            Text("No reels yet")
                .foregroundColor(.gray)
                .padding()
        }
        .frame(maxWidth: .infinity)
        .padding(RadiGuruSpacing.lg)
    }
}

struct CasesGridView: View {
    var body: some View {
        VStack {
            Text("No cases yet")
                .foregroundColor(.gray)
                .padding()
        }
        .frame(maxWidth: .infinity)
        .padding(RadiGuruSpacing.lg)
    }
}

// MARK: - Helper Extension
extension View {
    func margin(_ size: CGFloat) -> some View {
        padding(.horizontal, size)
    }
}

#if DEBUG
struct EnhancedProfileView_Previews: PreviewProvider {
    static var previews: some View {
        let mockProfile = Profile(
            id: "p1",
            username: "dr_sharma",
            fullName: "Dr. Rajesh Sharma",
            bio: "Cardiologist | Healthcare Innovator | Medical Education Advocate",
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
            socialLinks: ["twitter": "@drsharma"],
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
        NavigationView {
            EnhancedProfileView(profile: mockProfile)
        }
    }
}
#endif
