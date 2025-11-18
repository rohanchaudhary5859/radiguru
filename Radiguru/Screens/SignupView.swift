import SwiftUI

// MARK: - Signup Screen
struct SignupView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var fullName = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var registrationNumber = ""
    @State private var selectedSpeciality = "Select Speciality"
    @State private var hospital = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var showPassword = false
    @State private var showConfirmPassword = false
    @State private var medicalDegreeURL = ""
    @State private var governmentIDURL = ""
    @State private var isLoading = false
    @State private var currentStep = 1
    
    @EnvironmentObject var authViewModel: AuthViewModel
    
    let specialities = [
        "Select Speciality",
        "Cardiology",
        "Dermatology",
        "Neurology",
        "Orthopedics",
        "Pediatrics",
        "General Surgery",
        "Psychiatry",
        "Radiology",
        "Oncology"
    ]
    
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
                    
                    VStack(alignment: .center) {
                        Text("Create Account")
                            .font(RadiGuruTypography.title3)
                            .foregroundColor(RadiGuruColors.primary)
                        Text("Step \(currentStep) of 3")
                            .font(RadiGuruTypography.caption1)
                            .foregroundColor(RadiGuruColors.accent)
                    }
                    
                    Spacer()
                }
                .padding(RadiGuruSpacing.lg)
                
                // Progress Bar
                ProgressView(value: Double(currentStep) / 3.0)
                    .tint(RadiGuruColors.primary)
                    .padding(.horizontal, RadiGuruSpacing.lg)
                
                ScrollView {
                    VStack(spacing: RadiGuruSpacing.lg) {
                        if currentStep == 1 {
                            signupStep1View
                        } else if currentStep == 2 {
                            signupStep2View
                        } else {
                            signupStep3View
                        }
                    }
                    .padding(RadiGuruSpacing.lg)
                }
                
                // Action Buttons
                HStack(spacing: RadiGuruSpacing.lg) {
                    if currentStep > 1 {
                        Button(action: { currentStep -= 1 }) {
                            Text("Back")
                                .frame(maxWidth: .infinity)
                                .padding(RadiGuruSpacing.md)
                                .background(RadiGuruColors.secondary)
                                .foregroundColor(RadiGuruColors.primary)
                                .cornerRadius(RadiGuruRadius.md)
                                .overlay(
                                    RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                                        .stroke(RadiGuruColors.primary, lineWidth: 1)
                                )
                        }
                    }
                    
                    Button(action: {
                        if currentStep < 3 {
                            currentStep += 1
                        } else {
                            submitSignup()
                        }
                    }) {
                        HStack {
                            if isLoading && currentStep == 3 {
                                ProgressView()
                                    .tint(.white)
                            } else {
                                Text(currentStep == 3 ? "Submit" : "Next")
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding(RadiGuruSpacing.md)
                        .background(RadiGuruColors.primary)
                        .foregroundColor(.white)
                        .cornerRadius(RadiGuruRadius.md)
                        .font(RadiGuruTypography.headline)
                    }
                    .disabled(isLoading)
                }
                .padding(RadiGuruSpacing.lg)
            }
        }
        .navigationBarHidden(true)
    }
    
    // MARK: - Step 1: Personal Information
    var signupStep1View: some View {
        VStack(spacing: RadiGuruSpacing.lg) {
            Text("Personal Information")
                .font(RadiGuruTypography.title2)
                .foregroundColor(RadiGuruColors.primary)
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("Full Name")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                TextField("Enter your full name", text: $fullName)
                    .padding(RadiGuruSpacing.md)
                    .background(Color.white)
                    .cornerRadius(RadiGuruRadius.md)
                    .overlay(
                        RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                            .stroke(RadiGuruColors.border, lineWidth: 1)
                    )
            }
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("Email Address")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                TextField("Enter your email", text: $email)
                    .textContentType(.emailAddress)
                    .padding(RadiGuruSpacing.md)
                    .background(Color.white)
                    .cornerRadius(RadiGuruRadius.md)
                    .overlay(
                        RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                            .stroke(RadiGuruColors.border, lineWidth: 1)
                    )
            }
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("Phone Number")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                TextField("Enter your phone number", text: $phone)
                    .textContentType(.telephoneNumber)
                    .padding(RadiGuruSpacing.md)
                    .background(Color.white)
                    .cornerRadius(RadiGuruRadius.md)
                    .overlay(
                        RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                            .stroke(RadiGuruColors.border, lineWidth: 1)
                    )
            }
        }
    }
    
    // MARK: - Step 2: Medical Credentials
    var signupStep2View: some View {
        VStack(spacing: RadiGuruSpacing.lg) {
            Text("Medical Credentials")
                .font(RadiGuruTypography.title2)
                .foregroundColor(RadiGuruColors.primary)
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("Medical Registration Number")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                TextField("MRN-XXXXXX", text: $registrationNumber)
                    .padding(RadiGuruSpacing.md)
                    .background(Color.white)
                    .cornerRadius(RadiGuruRadius.md)
                    .overlay(
                        RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                            .stroke(RadiGuruColors.border, lineWidth: 1)
                    )
            }
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("Speciality")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                
                Menu {
                    ForEach(specialities, id: \.self) { spec in
                        Button(spec) {
                            selectedSpeciality = spec
                        }
                    }
                } label: {
                    HStack {
                        Text(selectedSpeciality)
                            .foregroundColor(.black)
                        Spacer()
                        Image(systemName: "chevron.down")
                            .foregroundColor(RadiGuruColors.primary)
                    }
                    .padding(RadiGuruSpacing.md)
                    .background(Color.white)
                    .cornerRadius(RadiGuruRadius.md)
                    .overlay(
                        RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                            .stroke(RadiGuruColors.border, lineWidth: 1)
                    )
                }
            }
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("Hospital / Clinic Name")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                TextField("Enter hospital name", text: $hospital)
                    .padding(RadiGuruSpacing.md)
                    .background(Color.white)
                    .cornerRadius(RadiGuruRadius.md)
                    .overlay(
                        RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                            .stroke(RadiGuruColors.border, lineWidth: 1)
                    )
            }
            
            // Document Upload
            VStack(alignment: .leading, spacing: RadiGuruSpacing.md) {
                Text("Upload Medical Documents")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                
                // Medical Degree
                Button(action: {}) {
                    HStack(spacing: RadiGuruSpacing.md) {
                        Image(systemName: "doc.fill")
                            .foregroundColor(RadiGuruColors.primary)
                        VStack(alignment: .leading, spacing: RadiGuruSpacing.xs) {
                            Text("Medical Degree")
                                .font(RadiGuruTypography.caption1)
                                .foregroundColor(.black)
                            Text("PDF, JPG, PNG")
                                .font(RadiGuruTypography.caption2)
                                .foregroundColor(RadiGuruColors.accent)
                        }
                        Spacer()
                        Image(systemName: "arrow.up.circle.fill")
                            .foregroundColor(RadiGuruColors.primary)
                    }
                    .padding(RadiGuruSpacing.md)
                    .background(RadiGuruColors.secondary)
                    .cornerRadius(RadiGuruRadius.md)
                    .overlay(
                        RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                            .stroke(RadiGuruColors.primary, lineWidth: 1)
                    )
                }
                
                // Government ID
                Button(action: {}) {
                    HStack(spacing: RadiGuruSpacing.md) {
                        Image(systemName: "id.card.fill")
                            .foregroundColor(RadiGuruColors.primary)
                        VStack(alignment: .leading, spacing: RadiGuruSpacing.xs) {
                            Text("Government ID")
                                .font(RadiGuruTypography.caption1)
                                .foregroundColor(.black)
                            Text("PDF, JPG, PNG")
                                .font(RadiGuruTypography.caption2)
                                .foregroundColor(RadiGuruColors.accent)
                        }
                        Spacer()
                        Image(systemName: "arrow.up.circle.fill")
                            .foregroundColor(RadiGuruColors.primary)
                    }
                    .padding(RadiGuruSpacing.md)
                    .background(RadiGuruColors.secondary)
                    .cornerRadius(RadiGuruRadius.md)
                    .overlay(
                        RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                            .stroke(RadiGuruColors.primary, lineWidth: 1)
                    )
                }
            }
        }
    }
    
    // MARK: - Step 3: Password & Confirmation
    var signupStep3View: some View {
        VStack(spacing: RadiGuruSpacing.lg) {
            Text("Create Password")
                .font(RadiGuruTypography.title2)
                .foregroundColor(RadiGuruColors.primary)
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("Password")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                
                HStack {
                    if showPassword {
                        TextField("Enter password", text: $password)
                    } else {
                        SecureField("Enter password", text: $password)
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
            
            // Terms
            HStack(spacing: RadiGuruSpacing.sm) {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(RadiGuruColors.success)
                Text("I agree to Terms of Service and Privacy Policy")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                Spacer()
            }
            .padding(RadiGuruSpacing.md)
            .background(RadiGuruColors.secondary)
            .cornerRadius(RadiGuruRadius.md)
        }
    }
    
    func submitSignup() {
        let signupRequest = SignupRequest(
            fullName: fullName,
            email: email,
            phone: phone,
            medicalRegistrationNumber: registrationNumber,
            speciality: selectedSpeciality,
            hospital: hospital,
            password: password,
            medicalDegreeURL: medicalDegreeURL,
            governmentIDURL: governmentIDURL
        )
        
        Task {
            isLoading = true
            await authViewModel.signup(request: signupRequest)
            isLoading = false
            presentationMode.wrappedValue.dismiss()
        }
    }
}

#Preview {
    SignupView()
        .environmentObject(AuthViewModel())
}
