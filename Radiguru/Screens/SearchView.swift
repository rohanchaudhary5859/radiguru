import SwiftUI

// MARK: - Search View
struct SearchView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var searchText = ""
    @State private var searchScope: SearchScope = .all
    
    enum SearchScope {
        case all, doctors, cases, specialties, hospitals
    }
    
    var body: some View {
        ZStack {
            RadiGuruColors.background.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Search Bar
                HStack {
                    Button(action: { presentationMode.wrappedValue.dismiss() }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(RadiGuruColors.primary)
                    }
                    
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(RadiGuruColors.accent)
                        
                        TextField("Search...", text: $searchText)
                            .textContentType(.none)
                        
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
                }
                .padding(RadiGuruSpacing.lg)
                .background(Color.white)
                .shadow(color: RadiGuruColors.border, radius: 2)
                
                // Scope Tabs
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: RadiGuruSpacing.md) {
                        ForEach([SearchScope.all, .doctors, .cases, .specialties, .hospitals], id: \.self) { scope in
                            Button(action: { searchScope = scope }) {
                                Text(scopeLabel(scope))
                                    .font(RadiGuruTypography.caption1)
                                    .padding(.horizontal, RadiGuruSpacing.md)
                                    .padding(.vertical, RadiGuruSpacing.sm)
                                    .background(searchScope == scope ? RadiGuruColors.primary : Color.white)
                                    .foregroundColor(searchScope == scope ? .white : RadiGuruColors.primary)
                                    .cornerRadius(RadiGuruRadius.md)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: RadiGuruRadius.md)
                                            .stroke(RadiGuruColors.primary, lineWidth: searchScope == scope ? 0 : 1)
                                    )
                            }
                        }
                    }
                    .padding(.horizontal, RadiGuruSpacing.lg)
                    .padding(.vertical, RadiGuruSpacing.md)
                }
                
                ScrollView {
                    VStack(spacing: RadiGuruSpacing.lg) {
                        if searchText.isEmpty {
                            // Recent Searches
                            VStack(alignment: .leading, spacing: RadiGuruSpacing.md) {
                                Text("Recent Searches")
                                    .font(RadiGuruTypography.headline)
                                    .foregroundColor(RadiGuruColors.primary)
                                    .padding(.horizontal, RadiGuruSpacing.lg)
                                
                                ForEach(["#Cardiology", "Dr. Sarah Johnson", "Heart Disease"], id: \.self) { search in
                                    HStack {
                                        Image(systemName: "clock.fill")
                                            .foregroundColor(RadiGuruColors.accent)
                                        
                                        Text(search)
                                            .font(RadiGuruTypography.body)
                                            .foregroundColor(.black)
                                        
                                        Spacer()
                                        
                                        Button(action: {}) {
                                            Image(systemName: "xmark")
                                                .foregroundColor(RadiGuruColors.accent)
                                        }
                                    }
                                    .padding(RadiGuruSpacing.md)
                                    .background(Color.white)
                                    .cornerRadius(RadiGuruRadius.md)
                                    .padding(.horizontal, RadiGuruSpacing.lg)
                                }
                            }
                        } else {
                            // Search Results
                            Text("Results for '\(searchText)'")
                                .font(RadiGuruTypography.headline)
                                .foregroundColor(RadiGuruColors.primary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, RadiGuruSpacing.lg)
                        }
                    }
                    .padding(.vertical, RadiGuruSpacing.lg)
                }
            }
        }
        .navigationBarHidden(true)
    }
    
    func scopeLabel(_ scope: SearchScope) -> String {
        switch scope {
        case .all: return "All"
        case .doctors: return "Doctors"
        case .cases: return "Cases"
        case .specialties: return "Specialties"
        case .hospitals: return "Hospitals"
        }
    }
}

#Preview {
    SearchView()
}
