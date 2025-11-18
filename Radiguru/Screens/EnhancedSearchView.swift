import SwiftUI

// MARK: - Enhanced Search Screen
struct EnhancedSearchView: View {
    @StateObject private var viewModel = EnhancedSearchViewModel()
    @State private var searchText = ""
    @State private var selectedTab: String = "recommendations"
    @State private var showFilters = false
    @State private var showCustomization = false
    
    var body: some View {
        NavigationView {
            ZStack {
                RadiGuruColors.background.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Search Bar
                    HStack(spacing: RadiGuruSpacing.md) {
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(RadiGuruColors.accent)
                            
                            TextField("Search doctors, speciality...", text: $searchText)
                                .onChange(of: searchText) { newValue in
                                    Task { await viewModel.search(query: newValue) }
                                }
                            
                            if !searchText.isEmpty {
                                Button(action: { searchText = "" }) {
                                    Image(systemName: "xmark.circle.fill")
                                        .foregroundColor(RadiGuruColors.accent)
                                }
                            }
                        }
                        .padding(RadiGuruSpacing.md)
                        .background(Color.white)
                        .cornerRadius(RadiGuruRadius.lg)
                        
                        Button(action: { showFilters = true }) {
                            Image(systemName: "slider.horizontal.3")
                                .foregroundColor(.white)
                                .padding(RadiGuruSpacing.md)
                                .background(RadiGuruColors.primary)
                                .cornerRadius(RadiGuruRadius.lg)
                        }
                    }
                    .padding(RadiGuruSpacing.lg)
                    .background(Color.white)
                    .shadow(color: RadiGuruColors.border, radius: 2)
                    
                    // Tabs
                    HStack(spacing: 0) {
                        TabOption(
                            title: "Recommendations",
                            isSelected: selectedTab == "recommendations",
                            icon: "sparkles"
                        ) { selectedTab = "recommendations" }
                        
                        TabOption(
                            title: "Results",
                            isSelected: selectedTab == "results",
                            icon: "list.bullet"
                        ) { selectedTab = "results" }
                        
                        TabOption(
                            title: "Filters",
                            isSelected: selectedTab == "filters",
                            icon: "line.3.horizontal.decrease"
                        ) { selectedTab = "filters" }
                    }
                    .padding(.horizontal, RadiGuruSpacing.lg)
                    .padding(.vertical, RadiGuruSpacing.md)
                    .background(Color.white)
                    .shadow(color: RadiGuruColors.border, radius: 1)
                    
                    // Content
                    ScrollView {
                        VStack(spacing: RadiGuruSpacing.lg) {
                            if selectedTab == "recommendations" {
                                recommendationsView
                            } else if selectedTab == "results" {
                                resultsView
                            } else {
                                filtersView
                            }
                        }
                        .padding(RadiGuruSpacing.lg)
                    }
                }
            }
            .navigationTitle("Discover Doctors")
            .navigationBarTitleDisplayMode(.inline)
        }
        .navigationViewStyle(.stack)
        .sheet(isPresented: $showCustomization) {
            CustomizationSheet(preferences: $viewModel.customizationPreferences)
        }
    }
    
    // MARK: - Recommendations View
    @ViewBuilder
    var recommendationsView: some View {
        VStack(spacing: RadiGuruSpacing.lg) {
            // Customization Button
            Button(action: { showCustomization = true }) {
                HStack {
                    Image(systemName: "sparkles.tv")
                        .foregroundColor(RadiGuruColors.primary)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Customize Recommendations")
                            .font(RadiGuruTypography.caption1)
                            .foregroundColor(.black)
                        Text("Current: \(viewModel.customizationPreferences.preferredStyle.rawValue)")
                            .font(RadiGuruTypography.caption2)
                            .foregroundColor(RadiGuruColors.accent)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .foregroundColor(RadiGuruColors.accent)
                }
                .padding(RadiGuruSpacing.lg)
                .background(Color.white)
                .cornerRadius(RadiGuruRadius.lg)
            }
            
            // Recommendation Cards
            if viewModel.isLoading {
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if viewModel.recommendations.isEmpty {
                VStack(spacing: RadiGuruSpacing.md) {
                    Image(systemName: "magnifyingglass.circle")
                        .font(.system(size: 48))
                        .foregroundColor(RadiGuruColors.accent)
                    
                    Text("No recommendations yet")
                        .font(RadiGuruTypography.body)
                        .foregroundColor(.gray)
                    
                    Text("Customize your preferences to get started")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.accent)
                }
                .frame(maxWidth: .infinity)
                .padding(RadiGuruSpacing.xxl)
            } else {
                ForEach(viewModel.recommendations) { rec in
                    RecommendationCard(recommendation: rec)
                }
            }
        }
    }
    
    // MARK: - Results View
    @ViewBuilder
    var resultsView: some View {
        if viewModel.searchResults.isEmpty {
            VStack(spacing: RadiGuruSpacing.md) {
                Image(systemName: "person.crop.circle.badge.questionmark")
                    .font(.system(size: 48))
                    .foregroundColor(RadiGuruColors.accent)
                
                Text("No doctors found")
                    .font(RadiGuruTypography.body)
                    .foregroundColor(.gray)
                
                Text("Try adjusting your search criteria")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.accent)
            }
            .frame(maxWidth: .infinity)
            .padding(RadiGuruSpacing.xxl)
        } else {
            VStack(spacing: RadiGuruSpacing.md) {
                ForEach(viewModel.searchResults) { profile in
                    ProfileSearchCard(profile: profile)
                }
            }
        }
    }
    
    // MARK: - Filters View
    @ViewBuilder
    var filtersView: some View {
        VStack(spacing: RadiGuruSpacing.lg) {
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("Recommendation Style")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                
                Picker("Style", selection: $viewModel.customizationPreferences.preferredStyle) {
                    ForEach(AICustomizationService.RecommendationStyle.allCases, id: \.self) { style in
                        Text(style.rawValue).tag(style)
                    }
                }
                .pickerStyle(.menu)
                .frame(maxWidth: .infinity)
                .padding(RadiGuruSpacing.md)
                .background(Color.white)
                .cornerRadius(RadiGuruRadius.md)
            }
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("Experience Range: \(viewModel.customizationPreferences.experienceRange.min) - \(viewModel.customizationPreferences.experienceRange.max) years")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                
                RangeSlider(
                    start: $viewModel.customizationPreferences.experienceRange.min,
                    end: $viewModel.customizationPreferences.experienceRange.max,
                    range: 0...60
                )
                .padding(RadiGuruSpacing.md)
                .background(Color.white)
                .cornerRadius(RadiGuruRadius.md)
            }
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("Specialities")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(RadiGuruColors.primary)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: RadiGuruSpacing.sm) {
                        ForEach(["Cardiology", "Neurology", "Orthopedics", "Surgery", "Pediatrics", "Dermatology"], id: \.self) { spec in
                            FilterChip(
                                title: spec,
                                isSelected: viewModel.customizationPreferences.preferredSpecialties.contains(spec)
                            ) {
                                if viewModel.customizationPreferences.preferredSpecialties.contains(spec) {
                                    viewModel.customizationPreferences.preferredSpecialties.removeAll { $0 == spec }
                                } else {
                                    viewModel.customizationPreferences.preferredSpecialties.append(spec)
                                }
                            }
                        }
                    }
                    .padding(RadiGuruSpacing.md)
                }
                .background(Color.white)
                .cornerRadius(RadiGuruRadius.md)
            }
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                HStack {
                    Text("Verified Doctors Only")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(.black)
                    
                    Spacer()
                    
                    Toggle(isOn: Binding(
                        get: { viewModel.customizationPreferences.minimumVerification != nil },
                        set: { isOn in
                            viewModel.customizationPreferences.minimumVerification = isOn ? .bronze : nil
                        }
                    )) {}
                    .tint(RadiGuruColors.primary)
                }
                .padding(RadiGuruSpacing.md)
                .background(Color.white)
                .cornerRadius(RadiGuruRadius.md)
            }
            
            Button(action: { Task { await viewModel.applyFilters() } }) {
                Text("Apply Filters")
                    .frame(maxWidth: .infinity)
                    .padding(RadiGuruSpacing.lg)
                    .background(RadiGuruColors.primary)
                    .foregroundColor(.white)
                    .cornerRadius(RadiGuruRadius.lg)
                    .font(RadiGuruTypography.headline)
            }
        }
    }
}

// MARK: - Supporting Components
struct RecommendationCard: View {
    let recommendation: ProfileRecommendationEngine.RecommendedProfile
    
    var body: some View {
        VStack(spacing: RadiGuruSpacing.md) {
            HStack(spacing: RadiGuruSpacing.md) {
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 60, height: 60)
                    .clipShape(Circle())
                
                VStack(alignment: .leading, spacing: RadiGuruSpacing.xs) {
                    HStack {
                        Text(recommendation.profile.username)
                            .font(RadiGuruTypography.headline)
                            .foregroundColor(.black)
                        
                        if recommendation.profile.verificationLevel != nil {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.system(size: 12))
                                .foregroundColor(.blue)
                        }
                    }
                    
                    Text("\(recommendation.profile.speciality) • \(recommendation.profile.experienceYears)y exp")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.accent)
                    
                    HStack(spacing: RadiGuruSpacing.sm) {
                        ForEach(recommendation.compatibilityTags.prefix(2), id: \.self) { tag in
                            Text(tag)
                                .font(RadiGuruTypography.caption2)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(RadiGuruColors.secondary)
                                .cornerRadius(4)
                                .foregroundColor(RadiGuruColors.primary)
                        }
                    }
                }
                
                VStack(alignment: .trailing, spacing: RadiGuruSpacing.xs) {
                    ZStack {
                        Circle()
                            .fill(RadiGuruColors.secondary)
                        
                        Text("\(Int(recommendation.matchScore))%")
                            .font(RadiGuruTypography.caption1)
                            .foregroundColor(RadiGuruColors.primary)
                    }
                    .frame(width: 50, height: 50)
                    
                    Text("Match")
                        .font(RadiGuruTypography.caption2)
                        .foregroundColor(.gray)
                }
            }
            
            Divider()
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text("Why recommended:")
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(.gray)
                
                ForEach(recommendation.reasons, id: \.self) { reason in
                    HStack(spacing: RadiGuruSpacing.sm) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 12))
                            .foregroundColor(RadiGuruColors.primary)
                        
                        Text(reason)
                            .font(RadiGuruTypography.caption2)
                            .foregroundColor(.black)
                    }
                }
            }
        }
        .padding(RadiGuruSpacing.lg)
        .background(Color.white)
        .cornerRadius(RadiGuruRadius.lg)
    }
}

struct ProfileSearchCard: View {
    let profile: Profile
    
    var body: some View {
        VStack(spacing: RadiGuruSpacing.md) {
            HStack(spacing: RadiGuruSpacing.md) {
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 60, height: 60)
                    .clipShape(Circle())
                
                VStack(alignment: .leading, spacing: RadiGuruSpacing.xs) {
                    Text(profile.fullName)
                        .font(RadiGuruTypography.headline)
                        .foregroundColor(.black)
                    
                    Text(profile.speciality)
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.accent)
                    
                    Label("\(profile.followers) followers", systemImage: "person.2")
                        .font(RadiGuruTypography.caption2)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                Button(action: {}) {
                    Image(systemName: "chevron.right")
                        .foregroundColor(RadiGuruColors.primary)
                }
            }
            
            if !profile.bio.isEmpty {
                Text(profile.bio)
                    .font(RadiGuruTypography.caption1)
                    .foregroundColor(.gray)
                    .lineLimit(2)
            }
        }
        .padding(RadiGuruSpacing.lg)
        .background(Color.white)
        .cornerRadius(RadiGuruRadius.lg)
    }
}

struct TabOption: View {
    let title: String
    let isSelected: Bool
    let icon: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 16))
                
                Text(title)
                    .font(RadiGuruTypography.caption2)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, RadiGuruSpacing.sm)
            .foregroundColor(isSelected ? RadiGuruColors.primary : .gray)
        }
    }
}

struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(RadiGuruTypography.caption1)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(isSelected ? RadiGuruColors.primary : RadiGuruColors.secondary)
                .foregroundColor(isSelected ? .white : RadiGuruColors.primary)
                .cornerRadius(16)
        }
    }
}

struct RangeSlider: View {
    @Binding var start: Int
    @Binding var end: Int
    let range: ClosedRange<Int>
    
    var body: some View {
        VStack(spacing: 8) {
            Slider(value: Binding(get: { Double(start) }, set: { start = Int($0) }), in: Double(range.lowerBound)...Double(end))
                .accentColor(RadiGuruColors.primary)
            
            Slider(value: Binding(get: { Double(end) }, set: { end = Int($0) }), in: Double(start)...Double(range.upperBound))
                .accentColor(RadiGuruColors.primary)
        }
    }
}

struct CustomizationSheet: View {
    @Environment(\.presentationMode) var presentationMode
    @Binding var preferences: AICustomizationService.CustomizationPreferences
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Recommendation Style")) {
                    Picker("Style", selection: $preferences.preferredStyle) {
                        ForEach(AICustomizationService.RecommendationStyle.allCases, id: \.self) { style in
                            Text(style.rawValue).tag(style)
                        }
                    }
                }
                
                Section(header: Text("Sort By")) {
                    Picker("Sort", selection: $preferences.sortBy) {
                        Text("Match Score").tag("matchScore")
                        Text("Experience").tag("experience")
                        Text("Followers").tag("followers")
                        Text("Recent").tag("recent")
                    }
                }
            }
            .navigationTitle("Customize Recommendations")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { presentationMode.wrappedValue.dismiss() }
                }
            }
        }
    }
}

#if DEBUG
struct EnhancedSearchView_Previews: PreviewProvider {
    static var previews: some View {
        EnhancedSearchView()
    }
}
#endif
