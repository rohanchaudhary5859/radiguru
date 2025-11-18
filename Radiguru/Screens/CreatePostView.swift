import SwiftUI
import PhotosUI
import UIKit

// MARK: - Create Post View
struct CreatePostView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var caption = ""
    @State private var caseDescription = ""
    @State private var selectedImages: [String] = []
    @State private var showingImagePicker = false
    @State private var uiImages: [UIImage] = []
    @State private var symptoms = ""
    @State private var diagnosis = ""
    @State private var procedureUsed = ""
    @State private var outcome = ""
    @State private var selectedSpeciality = "Cardiology"
    @State private var location = ""
    @State private var selectedTags: [String] = []
    @State private var isMedicalSensitive = false
    @State private var currentStep = 1
    @State private var selectedTemplate: CaseTemplateType = .opd
    @State private var isAnalyzing: Bool = false
    @State private var analysisResult: [String: Any]? = nil
    @State private var apiError: String? = nil
    
    var body: some View {
        NavigationView {
            ZStack {
                RadiGuruColors.background.ignoresSafeArea()
                
                VStack {
                    // Header
                    HStack {
                        Button(action: { presentationMode.wrappedValue.dismiss() }) {
                            Image(systemName: "xmark")
                                .foregroundColor(RadiGuruColors.primary)
                        }
                        
                        Text("Create Post")
                            .font(RadiGuruTypography.title3)
                            .foregroundColor(RadiGuruColors.primary)
                        
                        Spacer()
                        
                        Button(action: {}) {
                            Text("Post")
                                .font(RadiGuruTypography.headline)
                                .foregroundColor(RadiGuruColors.primary)
                        }
                    }
                    .padding(RadiGuruSpacing.lg)
                    .background(Color.white)
                    .shadow(color: RadiGuruColors.border, radius: 2)
                    
                    ScrollView {
                        VStack(spacing: RadiGuruSpacing.lg) {
                            if currentStep == 1 {
                                mediaSelectionView
                            } else if currentStep == 2 {
                                caseDetailsView
                            } else {
                                previewView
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
                            Task {
                                await handlePrimaryAction()
                            }
                        }) {
                            Text(currentStep == 3 ? "Share" : "Next")
                                .frame(maxWidth: .infinity)
                                .padding(RadiGuruSpacing.md)
                                .background(RadiGuruColors.primary)
                                .foregroundColor(.white)
                                .cornerRadius(RadiGuruRadius.md)
                                .font(RadiGuruTypography.headline)
                        }
                    }
                    .padding(RadiGuruSpacing.lg)
                }
            }
            .navigationBarHidden(true)
        }
        .navigationViewStyle(.stack)
    }

    // Primary action handler: navigate steps or submit
    func handlePrimaryAction() async {
        apiError = nil
        if currentStep < 3 {
            currentStep += 1
            return
        }

        // Submit: upload selected UI images (if any), create case on server and run analysis
        isAnalyzing = true
        do {
            var mediaURLs = selectedImages

            if !uiImages.isEmpty {
                var files: [(fieldName: String, fileName: String, mimeType: String, data: Data)] = []
                for (i, img) in uiImages.enumerated() {
                    if let jpg = img.jpegData(compressionQuality: 0.8) {
                        files.append((fieldName: "files", fileName: "image_\(i).jpg", mimeType: "image/jpeg", data: jpg))
                    }
                }

                if !files.isEmpty {
                    let uploadResp = try await APIClient.shared.uploadFiles(files)
                    if let uploaded = uploadResp["uploaded"] as? [[String: Any]] {
                        let urls = uploaded.compactMap { $0["url"] as? String }
                        mediaURLs.append(contentsOf: urls)
                        // clear images after upload
                        DispatchQueue.main.async { uiImages.removeAll() }
                    }
                }
            }

            let rawCase: [String: Any] = [
                "title": caption.isEmpty ? "Untitled Case" : String(caption.prefix(80)),
                "summary": caseDescription,
                "template": selectedTemplate.rawValue,
                "authorId": "doc_local",
                "symptoms": symptoms.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) },
                "diagnosis": diagnosis.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) },
                "procedure": procedureUsed,
                "outcome": outcome,
                "ageGroup": "",
                "bodyPart": "",
                "medications": [],
                "tags": selectedTags,
                "isSensitive": isMedicalSensitive,
                "privacy": "public",
                "media": mediaURLs.map { ["id": UUID().uuidString, "url": $0, "type": "image"] }
            ]

            // create case (mocked server)
            _ = try await APIClient.shared.createCase(rawCase: rawCase)

            // analyze case
            let analysis = try await APIClient.shared.analyzeCase(rawCase)
            DispatchQueue.main.async {
                self.analysisResult = analysis
                self.isAnalyzing = false
            }
        } catch {
            DispatchQueue.main.async {
                self.apiError = "Failed to submit case: \(error)"
                self.isAnalyzing = false
            }
        }
    }
    
    var mediaSelectionView: some View {
        VStack(spacing: RadiGuruSpacing.lg) {
            Text("Select Photos or Videos")
                .font(RadiGuruTypography.title2)
                .foregroundColor(RadiGuruColors.primary)
            
            VStack(spacing: RadiGuruSpacing.lg) {
                // Upload Area
                Button(action: { showingImagePicker = true }) {
                    VStack(spacing: RadiGuruSpacing.md) {
                        Image(systemName: "photo.badge.plus")
                            .font(.system(size: 50))
                            .foregroundColor(RadiGuruColors.primary)
                        
                        Text("Tap to upload")
                            .font(RadiGuruTypography.headline)
                            .foregroundColor(RadiGuruColors.primary)
                        
                        Text("JPG, PNG, or MP4")
                            .font(RadiGuruTypography.caption1)
                            .foregroundColor(RadiGuruColors.accent)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(RadiGuruSpacing.xxl)
                    .background(RadiGuruColors.secondary)
                    .cornerRadius(RadiGuruRadius.lg)
                    .overlay(
                        RoundedRectangle(cornerRadius: RadiGuruRadius.lg)
                            .stroke(RadiGuruColors.primary, lineWidth: 2)
                    )
                }

                // Thumbnails of selected images
                if !uiImages.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: RadiGuruSpacing.md) {
                            ForEach(Array(uiImages.enumerated()), id: \\.(offset)) { idx, img in
                                ZStack(alignment: .topTrailing) {
                                    Image(uiImage: img)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 100, height: 100)
                                        .clipped()
                                        .cornerRadius(RadiGuruRadius.md)

                                    Button(action: { uiImages.remove(at: idx) }) {
                                        Image(systemName: "xmark.circle.fill")
                                            .foregroundColor(.white)
                                            .background(Color.black.opacity(0.6))
                                            .clipShape(Circle())
                                    }
                                    .offset(x: -6, y: 6)
                                }
                            }
                        }
                        .padding(.top, RadiGuruSpacing.sm)
                    }
                }
                
                // Sensitivity Warning
                HStack(spacing: RadiGuruSpacing.md) {
                    Toggle(isOn: $isMedicalSensitive) {
                        VStack(alignment: .leading, spacing: RadiGuruSpacing.xs) {
                            Text("Medical Sensitive Content")
                                .font(RadiGuruTypography.caption1)
                                .foregroundColor(.black)
                            Text("Content will be auto-blurred")
                                .font(RadiGuruTypography.caption2)
                                .foregroundColor(RadiGuruColors.accent)
                        }
                    }
                    .tint(RadiGuruColors.primary)
                }
                .padding(RadiGuruSpacing.md)
                .background(Color.white)
                .cornerRadius(RadiGuruRadius.md)
                .overlay(
                    RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                        .stroke(RadiGuruColors.border, lineWidth: 1)
                )

                // Template Picker
                CaseCreationTemplatePickerView(selectedTemplate: $selectedTemplate)
            }
            .sheet(isPresented: $showingImagePicker) {
                ImagePicker(images: $uiImages)
            }
        }
    }
    
    var caseDetailsView: some View {
        VStack(spacing: RadiGuruSpacing.lg) {
            Text("Case Details")
                .font(RadiGuruTypography.title2)
                .foregroundColor(RadiGuruColors.primary)
            
            VStack(spacing: RadiGuruSpacing.lg) {
                // Caption
                VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                    Text("Caption")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.primary)
                    
                    TextEditor(text: $caption)
                        .frame(height: 100)
                        .padding(RadiGuruSpacing.sm)
                        .background(Color.white)
                        .cornerRadius(RadiGuruRadius.md)
                        .overlay(
                            RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                                .stroke(RadiGuruColors.border, lineWidth: 1)
                        )
                }
                
                // Symptoms
                VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                    Text("Symptoms")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.primary)
                    
                    TextField("Enter symptoms", text: $symptoms)
                        .padding(RadiGuruSpacing.md)
                        .background(Color.white)
                        .cornerRadius(RadiGuruRadius.md)
                        .overlay(
                            RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                                .stroke(RadiGuruColors.border, lineWidth: 1)
                        )
                }
                
                // Diagnosis
                VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                    Text("Diagnosis")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.primary)
                    
                    TextField("Enter diagnosis", text: $diagnosis)
                        .padding(RadiGuruSpacing.md)
                        .background(Color.white)
                        .cornerRadius(RadiGuruRadius.md)
                        .overlay(
                            RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                                .stroke(RadiGuruColors.border, lineWidth: 1)
                        )
                }
                
                // Procedure
                VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                    Text("Procedure Used")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.primary)
                    
                    TextField("Enter procedure", text: $procedureUsed)
                        .padding(RadiGuruSpacing.md)
                        .background(Color.white)
                        .cornerRadius(RadiGuruRadius.md)
                        .overlay(
                            RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                                .stroke(RadiGuruColors.border, lineWidth: 1)
                        )
                }
                
                // Outcome
                VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                    Text("Outcome")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.primary)
                    
                    TextField("Enter outcome", text: $outcome)
                        .padding(RadiGuruSpacing.md)
                        .background(Color.white)
                        .cornerRadius(RadiGuruRadius.md)
                        .overlay(
                            RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                                .stroke(RadiGuruColors.border, lineWidth: 1)
                        )
                }
                
                // Location
                VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                    Text("Location / Hospital")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.primary)
                    
                    TextField("Add location (optional)", text: $location)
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
    }
    
    var previewView: some View {
        VStack(spacing: RadiGuruSpacing.lg) {
            Text("Preview")
                .font(RadiGuruTypography.title2)
                .foregroundColor(RadiGuruColors.primary)
            
            // Preview Card
            PostPreviewCard(
                caption: caption,
                symptoms: symptoms,
                diagnosis: diagnosis,
                procedureUsed: procedureUsed,
                outcome: outcome,
                location: location
            )

            if isAnalyzing {
                ProgressView("Analyzing case...")
                    .padding()
            }

            if let analysis = analysisResult {
                AIAnalysisResultView(analysis: analysis)
            }

            if let apiError = apiError {
                Text(apiError)
                    .foregroundColor(.red)
                    .font(RadiGuruTypography.caption1)
            }
        }
    }
}

struct PostPreviewCard: View {
    let caption: String
    let symptoms: String
    let diagnosis: String
    let procedureUsed: String
    let outcome: String
    let location: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: RadiGuruSpacing.md) {
            Text(caption)
                .font(RadiGuruTypography.body)
                .foregroundColor(.black)
                .lineLimit(4)
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                if !symptoms.isEmpty {
                    Label(symptoms, systemImage: "stethoscope")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.primary)
                }
                
                if !diagnosis.isEmpty {
                    Label(diagnosis, systemImage: "doc.text.fill")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.primary)
                }
                
                if !outcome.isEmpty {
                    Label(outcome, systemImage: "checkmark.circle.fill")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.success)
                }
            }
            
            if !location.isEmpty {
                Label(location, systemImage: "location.fill")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
            }
        }
        .padding(RadiGuruSpacing.lg)
        .background(Color.white)
        .cornerRadius(RadiGuruRadius.lg)
        .overlay(
            RoundedRectangle(cornerRadius: RadiGuruRadius.lg)
                .stroke(RadiGuruColors.border, lineWidth: 1)
        )
    }
}

#Preview {
    CreatePostView()
}
