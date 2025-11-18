import SwiftUI

// MARK: - Login Screen
struct LoginView: View {
    @Binding var isLoggedIn: Bool
    @State private var emailOrPhone = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var showForgotPassword = false
    @State private var showSignup = false
    @State private var isLoading = false
    
    @EnvironmentObject var authViewModel: AuthViewModel
    
    var body: some View {
        NavigationView {
            ZStack {
                RadiGuruColors.background.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: RadiGuruSpacing.lg) {
                        // Header
                        VStack(spacing: RadiGuruSpacing.md) {
                            Image(systemName: "heart.circle.fill")
                                .font(.system(size: 60))
                                .foregroundColor(RadiGuruColors.primary)
                            
                            Text("RadiGuru")
                                .font(RadiGuruTypography.title1)
                                .foregroundColor(RadiGuruColors.primary)
                        }
                        .padding(.vertical, RadiGuruSpacing.xxl)
                        
                        // Form
                        VStack(spacing: RadiGuruSpacing.lg) {
                            // Email/Phone
                            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                                Label("Email or Phone", systemImage: "envelope.fill")
                                    .font(RadiGuruTypography.caption1)
                                    .foregroundColor(RadiGuruColors.primary)
                                
                                TextField("Enter your email or phone", text: $emailOrPhone)
                                    .textContentType(.emailAddress)
                                    .padding(RadiGuruSpacing.md)
                                    .background(Color.white)
                                    .cornerRadius(RadiGuruRadius.md)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                                            .stroke(RadiGuruColors.border, lineWidth: 1)
                                    )
                            }
                            
                            // Password
                            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                                Label("Password", systemImage: "lock.fill")
                                    .font(RadiGuruTypography.caption1)
                                    .foregroundColor(RadiGuruColors.primary)
                                
                                HStack {
                                    if showPassword {
                                        TextField("Enter your password", text: $password)
                                    } else {
                                        SecureField("Enter your password", text: $password)
                                    }
                                    
                                    Button(action: { showPassword.toggle() }) {
                                        Image(systemName: showPassword ? "eye.slash.fill" : "eye.fill")
                                            .foregroundColor(RadiGuruColors.accent)
                                    }
                                }
                                .padding(RadiGuruSpacing.md)
                                .background(Color.white)
                                .cornerRadius(RadiGuruRadius.md)
                                .overlay(
                                    RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                                        .stroke(RadiGuruColors.border, lineWidth: 1)
                                )
                            }
                            
                            // Forgot Password
                            HStack {
                                Spacer()
                                NavigationLink(
                                    destination: ForgotPasswordView(),
                                    label: {
                                        Text("Forgot Password?")
                                            .font(RadiGuruTypography.caption1)
                                            .foregroundColor(RadiGuruColors.primary)
                                    }
                                )
                            }
                            
                            // Sign In Button
                            Button(action: {
                                Task {
                                    isLoading = true
                                    await authViewModel.login(emailOrPhone: emailOrPhone, password: password)
                                    isLoading = false
                                    isLoggedIn = authViewModel.isAuthenticated
                                }
                            }) {
                                HStack {
                                    if isLoading {
                                        ProgressView()
                                            .tint(.white)
                                    } else {
                                        Text("Sign In")
                                    }
                                }
                                .frame(maxWidth: .infinity)
                                .padding(RadiGuruSpacing.md)
                                .background(RadiGuruColors.primary)
                                .foregroundColor(.white)
                                .cornerRadius(RadiGuruRadius.md)
                                .font(RadiGuruTypography.headline)
                            }
                            .disabled(isLoading || emailOrPhone.isEmpty || password.isEmpty)
                            
                            // Divider
                            HStack {
                                Divider()
                                Text("or")
                                    .font(RadiGuruTypography.caption1)
                                    .foregroundColor(RadiGuruColors.accent)
                                Divider()
                            }
                            
                            // Create Account
                            VStack(spacing: RadiGuruSpacing.md) {
                                Text("New to RadiGuru?")
                                    .font(RadiGuruTypography.body)
                                    .foregroundColor(RadiGuruColors.accent)
                                
                                NavigationLink(
                                    destination: SignupView(),
                                    label: {
                                        Text("Create Account")
                                            .frame(maxWidth: .infinity)
                                            .padding(RadiGuruSpacing.md)
                                            .background(RadiGuruColors.secondary)
                                            .foregroundColor(RadiGuruColors.primary)
                                            .cornerRadius(RadiGuruRadius.md)
                                            .font(RadiGuruTypography.headline)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                                                    .stroke(RadiGuruColors.primary, lineWidth: 2)
                                            )
                                    }
                                )
                            }
                        }
                        .padding(RadiGuruSpacing.lg)
                        .background(Color.white)
                        .cornerRadius(RadiGuruRadius.lg)
                        .shadow(color: RadiGuruColors.border, radius: 8)
                        
                        Spacer()
                    }
                    .padding(RadiGuruSpacing.lg)
                }
            }
            .navigationBarHidden(true)
        }
        .navigationViewStyle(.stack)
    }
}

#Preview {
    @State var isLoggedIn = false
    return LoginView(isLoggedIn: $isLoggedIn)
        .environmentObject(AuthViewModel())
}
