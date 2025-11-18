import SwiftUI

// MARK: - Explore View
struct ExploreView: View {
    @StateObject private var viewModel = ExploreViewModel()
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            ZStack {
                RadiGuruColors.background.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Search Bar
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(RadiGuruColors.accent)
                        
                        TextField("Search cases, doctors...", text: $searchText)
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
                    .padding(RadiGuruSpacing.lg)
                    
                    ScrollView {
                        VStack(spacing: RadiGuruSpacing.lg) {
                            // Categories
                            Text("Specialities")
                                .font(RadiGuruTypography.headline)
                                .foregroundColor(RadiGuruColors.primary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, RadiGuruSpacing.lg)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: RadiGuruSpacing.md) {
                                    ForEach(viewModel.categories) { category in
                                        CategoryPill(category: category)
                                    }
                                }
                                .padding(.horizontal, RadiGuruSpacing.lg)
                            }
                            
                            // Trending
                            Text("Trending Cases")
                                .font(RadiGuruTypography.headline)
                                .foregroundColor(RadiGuruColors.primary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, RadiGuruSpacing.lg)
                            
                            LazyVGrid(columns: [
                                GridItem(.flexible(), spacing: RadiGuruSpacing.md),
                                GridItem(.flexible(), spacing: RadiGuruSpacing.md)
                            ], spacing: RadiGuruSpacing.md) {
                                ForEach(viewModel.trendingCases) { post in
                                    TrendingPostCard(post: post)
                                }
                            }
                            .padding(.horizontal, RadiGuruSpacing.lg)
                        }
                        .padding(.vertical, RadiGuruSpacing.md)
                    }
                }
            }
            .navigationBarHidden(true)
        }
        .navigationViewStyle(.stack)
    }
}

struct CategoryPill: View {
    let category: Category
    @State private var isSelected = false
    
    var body: some View {
        VStack(alignment: .center, spacing: RadiGuruSpacing.sm) {
            Text(category.icon)
                .font(.system(size: 28))
            
            Text(category.name)
                .font(RadiGuruTypography.caption1)
                .foregroundColor(isSelected ? .white : RadiGuruColors.primary)
        }
        .frame(width: 80, height: 100)
        .background(isSelected ? RadiGuruColors.primary : Color.white)
        .cornerRadius(RadiGuruRadius.lg)
        .overlay(
            RoundedRectangle(cornerRadius: RadiGuruRadius.lg)
                .stroke(RadiGuruColors.primary, lineWidth: isSelected ? 0 : 1)
        )
        .onTapGesture {
            withAnimation {
                isSelected.toggle()
            }
        }
    }
}

struct TrendingPostCard: View {
    let post: Post
    
    var body: some View {
        VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
            ZStack(alignment: .bottomLeading) {
                Rectangle()
                    .fill(RadiGuruColors.secondary)
                    .aspectRatio(1, contentMode: .fit)
                
                VStack {
                    Image(systemName: "photo.fill")
                        .font(.system(size: 32))
                        .foregroundColor(RadiGuruColors.accent)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                VStack(alignment: .leading, spacing: RadiGuruSpacing.xs) {
                    Label(post.doctor.speciality, systemImage: "stethoscope")
                        .font(RadiGuruTypography.caption2)
                        .foregroundColor(.white)
                }
                .padding(RadiGuruSpacing.md)
                .background(Color.black.opacity(0.6))
            }
            
            Text(post.caption)
                .font(RadiGuruTypography.caption1)
                .foregroundColor(.black)
                .lineLimit(2)
            
            HStack(spacing: RadiGuruSpacing.md) {
                Label("\(post.likesCount)", systemImage: "heart.fill")
                    .font(RadiGuruTypography.caption2)
                    .foregroundColor(RadiGuruColors.error)
                
                Label("\(post.commentsCount)", systemImage: "bubble.right.fill")
                    .font(RadiGuruTypography.caption2)
                    .foregroundColor(RadiGuruColors.primary)
            }
        }
        .background(Color.white)
        .cornerRadius(RadiGuruRadius.md)
        .shadow(color: RadiGuruColors.border, radius: 2)
    }
}

#Preview {
    ExploreView()
}
