import SwiftUI

// MARK: - Forgot Password View
struct ForgotPasswordView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var emailOrPhone = ""
    @State private var otp = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""
    @State private var currentStep: ForgotPasswordStep = .emailEntry
    @State private var isLoading = false
    @State private var showPassword = false
    @State private var showConfirmPassword = false
    
    @EnvironmentObject var authViewModel: AuthViewModel
    
    enum ForgotPasswordStep {
        case emailEntry
        case otpVerification
        case passwordReset
        case success
    }
    
    var body: some View {
        ZStack {
            RadiGuruColors.background.ignoresSafeArea()
            
            VStack {
                // Header
                HStack {
                    Button(action: { presentationMode.wrappedValue.dismiss() }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(RadiGuruColors.primary)
                    }
                    
                    Text("Reset Password")
                        .font(RadiGuruTypography.title3)
                        .foregroundColor(RadiGuruColors.primary)
                    
                    Spacer()
                }
                .padding(RadiGuruSpacing.lg)
                
                ScrollView {
                    VStack(spacing: RadiGuruSpacing.lg) {
                        if currentStep == .emailEntry {
                            emailEntryView
                        } else if currentStep == .otpVerification {
                            otpVerificationView
                        } else if currentStep == .passwordReset {
                            passwordResetView
                        } else {
                            successView
                        }
                    }
                    .padding(RadiGuruSpacing.lg)
                }
                
                Spacer()
            }
        }
        .navigationBarHidden(true)
    }
    
    var emailEntryView: some View {
        VStack(spacing: RadiGuruSpacing.lg) {
            VStack(alignment: .center, spacing: RadiGuruSpacing.md) {
                Image(systemName: "envelope.open.fill")
                    .font(.system(size: 50))
                    .foregroundColor(RadiGuruColors.primary)
                
                Text("Enter Email or Phone")
                    .font(RadiGuruTypography.title2)
                    .foregroundColor(RadiGuruColors.primary)
                
                Text("We'll send you a verification code")
                    .font(RadiGuruTypography.body)
                    .foregroundColor(RadiGuruColors.accent)
            }
            .padding(.vertical, RadiGuruSpacing.xxl)
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("Email or Phone")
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
            
            Button(action: {
                Task {
                    isLoading = true
                    await authViewModel.requestPasswordReset(emailOrPhone: emailOrPhone)
                    isLoading = false
                    withAnimation {
                        currentStep = .otpVerification
                    }
                }
            }) {
                HStack {
                    if isLoading {
                        ProgressView().tint(.white)
                    } else {
                        Text("Send Code")
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(RadiGuruSpacing.md)
                .background(RadiGuruColors.primary)
                .foregroundColor(.white)
                .cornerRadius(RadiGuruRadius.md)
                .font(RadiGuruTypography.headline)
            }
            .disabled(isLoading || emailOrPhone.isEmpty)
        }
    }
    
    var otpVerificationView: some View {
        VStack(spacing: RadiGuruSpacing.lg) {
            VStack(alignment: .center, spacing: RadiGuruSpacing.md) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 50))
                    .foregroundColor(RadiGuruColors.success)
                
                Text("Verification Code")
                    .font(RadiGuruTypography.title2)
                    .foregroundColor(RadiGuruColors.primary)
                
                Text("Enter the 6-digit code sent to your \(emailOrPhone)")
                    .font(RadiGuruTypography.body)
                    .foregroundColor(RadiGuruColors.accent)
                    .multilineTextAlignment(.center)
            }
            .padding(.vertical, RadiGuruSpacing.xxl)
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("Enter Code")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                
                TextField("000000", text: $otp)
                    .keyboardType(.numberPad)
                    .padding(RadiGuruSpacing.md)
                    .background(Color.white)
                    .cornerRadius(RadiGuruRadius.md)
                    .overlay(
                        RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                            .stroke(RadiGuruColors.border, lineWidth: 1)
                    )
                    .tracking(4)
            }
            
            Button(action: {
                Task {
                    isLoading = true
                    await authViewModel.verifyOTP(code: otp)
                    isLoading = false
                    withAnimation {
                        currentStep = .passwordReset
                    }
                }
            }) {
                HStack {
                    if isLoading {
                        ProgressView().tint(.white)
                    } else {
                        Text("Verify Code")
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(RadiGuruSpacing.md)
                .background(RadiGuruColors.primary)
                .foregroundColor(.white)
                .cornerRadius(RadiGuruRadius.md)
                .font(RadiGuruTypography.headline)
            }
            .disabled(isLoading || otp.count != 6)
        }
    }
    
    var passwordResetView: some View {
        VStack(spacing: RadiGuruSpacing.lg) {
            VStack(alignment: .center, spacing: RadiGuruSpacing.md) {
                Image(systemName: "lock.circle.fill")
                    .font(.system(size: 50))
                    .foregroundColor(RadiGuruColors.primary)
                
                Text("Create New Password")
                    .font(RadiGuruTypography.title2)
                    .foregroundColor(RadiGuruColors.primary)
                
                Text("Enter a strong password")
                    .font(RadiGuruTypography.body)
                    .foregroundColor(RadiGuruColors.accent)
            }
            .padding(.vertical, RadiGuruSpacing.xxl)
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("New Password")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                
                HStack {
                    if showPassword {
                        TextField("Enter password", text: $newPassword)
                    } else {
                        SecureField("Enter password", text: $newPassword)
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
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("Confirm Password")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                
                HStack {
                    if showConfirmPassword {
                        TextField("Confirm password", text: $confirmPassword)
                    } else {
                        SecureField("Confirm password", text: $confirmPassword)
                    }
                    
                    Button(action: { showConfirmPassword.toggle() }) {
                        Image(systemName: showConfirmPassword ? "eye.slash.fill" : "eye.fill")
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
            
            Button(action: {
                withAnimation {
                    currentStep = .success
                }
            }) {
                HStack {
                    if isLoading {
                        ProgressView().tint(.white)
                    } else {
                        Text("Update Password")
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(RadiGuruSpacing.md)
                .background(RadiGuruColors.primary)
                .foregroundColor(.white)
                .cornerRadius(RadiGuruRadius.md)
                .font(RadiGuruTypography.headline)
            }
            .disabled(isLoading || newPassword != confirmPassword || newPassword.isEmpty)
        }
    }
    
    var successView: some View {
        VStack(spacing: RadiGuruSpacing.xxl) {
            Image(systemName: "checkmark.circle")
                .font(.system(size: 80))
                .foregroundColor(RadiGuruColors.success)
            
            VStack(alignment: .center, spacing: RadiGuruSpacing.md) {
                Text("Password Updated!")
                    .font(RadiGuruTypography.title2)
                    .foregroundColor(RadiGuruColors.primary)
                
                Text("Your password has been successfully reset. You can now log in with your new password.")
                    .font(RadiGuruTypography.body)
                    .foregroundColor(RadiGuruColors.accent)
                    .multilineTextAlignment(.center)
            }
            
            Button(action: {
                presentationMode.wrappedValue.dismiss()
            }) {
                Text("Back to Login")
                    .frame(maxWidth: .infinity)
                    .padding(RadiGuruSpacing.md)
                    .background(RadiGuruColors.primary)
                    .foregroundColor(.white)
                    .cornerRadius(RadiGuruRadius.md)
                    .font(RadiGuruTypography.headline)
            }
            
            Spacer()
        }
        .padding(.vertical, RadiGuruSpacing.xxl)
    }
}

#Preview {
    ForgotPasswordView()
        .environmentObject(AuthViewModel())
}
