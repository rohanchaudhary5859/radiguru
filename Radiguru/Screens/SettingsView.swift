import SwiftUI

// MARK: - Settings View
struct SettingsView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var twoFactorEnabled = false
    @State private var notificationsEnabled = true
    @State private var activityStatusEnabled = true
    @State private var showLogoutAlert = false
    
    var body: some View {
        ZStack {
            RadiGuruColors.background.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: { presentationMode.wrappedValue.dismiss() }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(RadiGuruColors.primary)
                    }
                    
                    Text("Settings")
                        .font(RadiGuruTypography.title2)
                        .foregroundColor(RadiGuruColors.primary)
                    
                    Spacer()
                }
                .padding(RadiGuruSpacing.lg)
                .background(Color.white)
                .shadow(color: RadiGuruColors.border, radius: 2)
                
                ScrollView {
                    VStack(spacing: RadiGuruSpacing.lg) {
                        // Account Settings
                        SettingsSectionView(title: "Account") {
                            SettingsItemView(icon: "person.fill", label: "Edit Profile", action: {})
                            SettingsItemView(icon: "lock.fill", label: "Change Password", action: {})
                            SettingsItemView(icon: "phone.fill", label: "Phone Number", action: {})
                            SettingsItemView(icon: "envelope.fill", label: "Email Address", action: {})
                        }
                        
                        // Security
                        SettingsSectionView(title: "Security & Privacy") {
                            SettingsToggleView(icon: "checkmark.shield.fill", label: "Two-Factor Authentication", isOn: $twoFactorEnabled)
                            SettingsItemView(icon: "eye.fill", label: "Account Privacy", action: {})
                            SettingsItemView(icon: "hand.raised.fill", label: "Blocked Accounts", action: {})
                            SettingsItemView(icon: "xmark.circle.fill", label: "Data Download", action: {})
                        }
                        
                        // Notifications
                        SettingsSectionView(title: "Notifications") {
                            SettingsToggleView(icon: "bell.fill", label: "All Notifications", isOn: $notificationsEnabled)
                            SettingsItemView(icon: "heart.fill", label: "Likes", action: {})
                            SettingsItemView(icon: "bubble.right.fill", label: "Comments", action: {})
                            SettingsItemView(icon: "person.badge.plus", label: "Follows", action: {})
                        }
                        
                        // Activity
                        SettingsSectionView(title: "Activity") {
                            SettingsToggleView(icon: "circle.fill", label: "Activity Status", isOn: $activityStatusEnabled)
                            SettingsItemView(icon: "clock.fill", label: "Login Activity", action: {})
                            SettingsItemView(icon: "app.badge.fill", label: "Apps & Devices", action: {})
                        }
                        
                        // Support
                        SettingsSectionView(title: "Help & Support") {
                            SettingsItemView(icon: "questionmark.circle.fill", label: "Help Center", action: {})
                            SettingsItemView(icon: "exclamationmark.bubble.fill", label: "Report a Problem", action: {})
                            SettingsItemView(icon: "star.fill", label: "Rate RadiGuru", action: {})
                        }
                        
                        // About
                        SettingsSectionView(title: "About") {
                            SettingsItemView(icon: "info.circle.fill", label: "Verification Status", action: {})
                            SettingsItemView(icon: "doc.text.fill", label: "Terms of Service", action: {})
                            SettingsItemView(icon: "shield.fill", label: "Privacy Policy", action: {})
                        }
                        
                        // Logout
                        Button(action: { showLogoutAlert = true }) {
                            HStack {
                                Image(systemName: "arrow.right.circle.fill")
                                    .foregroundColor(RadiGuruColors.error)
                                
                                Text("Logout")
                                    .font(RadiGuruTypography.headline)
                                    .foregroundColor(RadiGuruColors.error)
                                
                                Spacer()
                            }
                            .padding(RadiGuruSpacing.lg)
                            .background(Color.white)
                            .cornerRadius(RadiGuruRadius.lg)
                        }
                        
                        // Delete Account
                        Button(action: {}) {
                            HStack {
                                Image(systemName: "trash.fill")
                                    .foregroundColor(RadiGuruColors.error)
                                
                                Text("Delete Account")
                                    .font(RadiGuruTypography.headline)
                                    .foregroundColor(RadiGuruColors.error)
                                
                                Spacer()
                            }
                            .padding(RadiGuruSpacing.lg)
                            .background(Color.white)
                            .cornerRadius(RadiGuruRadius.lg)
                        }
                    }
                    .padding(RadiGuruSpacing.lg)
                }
            }
        }
        .navigationBarHidden(true)
        .alert("Logout", isPresented: $showLogoutAlert) {
            Button("Logout", role: .destructive) {
                authViewModel.logout()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Are you sure you want to logout?")
        }
    }
}

struct SettingsSectionView<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: RadiGuruSpacing.md) {
            Text(title)
                .font(RadiGuruTypography.headline)
                .foregroundColor(RadiGuruColors.primary)
                .padding(.horizontal, RadiGuruSpacing.lg)
            
            VStack(spacing: 0) {
                content
            }
            .background(Color.white)
            .cornerRadius(RadiGuruRadius.lg)
            .overflow(hidden)
        }
    }
}

struct SettingsItemView: View {
    let icon: String
    let label: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: RadiGuruSpacing.md) {
                Image(systemName: icon)
                    .foregroundColor(RadiGuruColors.primary)
                    .frame(width: 24)
                
                Text(label)
                    .font(RadiGuruTypography.body)
                    .foregroundColor(.black)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(RadiGuruColors.accent)
            }
            .padding(RadiGuruSpacing.lg)
            .background(Color.white)
            .overlay(
                Divider(),
                alignment: .bottom
            )
        }
    }
}

struct SettingsToggleView: View {
    let icon: String
    let label: String
    @Binding var isOn: Bool
    
    var body: some View {
        HStack(spacing: RadiGuruSpacing.md) {
            Image(systemName: icon)
                .foregroundColor(RadiGuruColors.primary)
                .frame(width: 24)
            
            Text(label)
                .font(RadiGuruTypography.body)
                .foregroundColor(.black)
            
            Spacer()
            
            Toggle("", isOn: $isOn)
                .tint(RadiGuruColors.primary)
        }
        .padding(RadiGuruSpacing.lg)
        .background(Color.white)
        .overlay(
            Divider(),
            alignment: .bottom
        )
    }
}

#Preview {
    SettingsView()
        .environmentObject(AuthViewModel())
}
