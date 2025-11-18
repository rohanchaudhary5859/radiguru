import SwiftUI

// MARK: - Home Feed View
struct HomeFeedView: View {
    @EnvironmentObject var feedViewModel: FeedViewModel
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var showCreatePost = false
    @State private var showNotifications = false
    @State private var showSearch = false
    
    var body: some View {
        NavigationView {
            ZStack {
                RadiGuruColors.background.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Navigation Bar
                    HStack {
                        Text("RadiGuru")
                            .font(RadiGuruTypography.title2)
                            .foregroundColor(RadiGuruColors.primary)
                        
                        Spacer()
                        
                        HStack(spacing: RadiGuruSpacing.lg) {
                            NavigationLink(destination: SearchView()) {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(RadiGuruColors.primary)
                            }
                            
                            NavigationLink(destination: NotificationsView()) {
                                Image(systemName: "bell.fill")
                                    .foregroundColor(RadiGuruColors.primary)
                            }
                            
                            NavigationLink(destination: LiveView()) {
                                Image(systemName: "play.circle.fill")
                                    .foregroundColor(RadiGuruColors.primary)
                            }
                        }
                    }
                    .padding(RadiGuruSpacing.lg)
                    .background(Color.white)
                    .shadow(color: RadiGuruColors.border, radius: 2)
                    
                    // Feed Content
                    ScrollView {
                        VStack(spacing: RadiGuruSpacing.lg) {
                            // Story Bar
                            StoryBarView()
                            
                            // Posts Feed
                            if feedViewModel.isLoading {
                                ProgressView()
                                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                            } else {
                                LazyVStack(spacing: RadiGuruSpacing.lg) {
                                    ForEach(feedViewModel.posts) { post in
                                        PostCardView(post: post)
                                    }
                                }
                                .padding(.vertical, RadiGuruSpacing.md)
                            }
                        }
                    }
                }
                
                // Floating Action Button
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        FloatingActionButton(showCreatePost: $showCreatePost)
                    }
                    .padding(RadiGuruSpacing.lg)
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showCreatePost) {
                CreatePostView()
            }
        }
        .navigationViewStyle(.stack)
    }
}

// MARK: - Story Bar
struct StoryBarView: View {
    @EnvironmentObject var feedViewModel: FeedViewModel
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: RadiGuruSpacing.md) {
                // Add Story
                VStack(spacing: RadiGuruSpacing.xs) {
                    ZStack(alignment: .bottomTrailing) {
                        Circle()
                            .fill(RadiGuruColors.secondary)
                            .frame(width: 60, height: 60)
                        
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 20))
                            .foregroundColor(RadiGuruColors.primary)
                    }
                    
                    Text("Your Story")
                        .font(RadiGuruTypography.caption2)
                        .foregroundColor(.black)
                }
                
                // Doctor Stories
                ForEach(feedViewModel.stories) { story in
                    VStack(spacing: RadiGuruSpacing.xs) {
                        Circle()
                            .strokeBorder(
                                LinearGradient(
                                    gradient: Gradient(colors: [RadiGuruColors.primary, RadiGuruColors.accent]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 2
                            )
                            .background(
                                Circle()
                                    .fill(RadiGuruColors.secondary)
                            )
                            .frame(width: 60, height: 60)
                        
                        Text(story.doctor.fullName.split(separator: " ").first ?? "")
                            .font(RadiGuruTypography.caption2)
                            .lineLimit(1)
                            .foregroundColor(.black)
                    }
                }
            }
            .padding(.horizontal, RadiGuruSpacing.lg)
            .padding(.vertical, RadiGuruSpacing.md)
        }
    }
}

// MARK: - Post Card View
struct PostCardView: View {
    let post: Post
    @State private var isLiked = false
    @State private var isSaved = false
    @EnvironmentObject var feedViewModel: FeedViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            // Post Header
            HStack {
                VStack(alignment: .leading, spacing: RadiGuruSpacing.xs) {
                    HStack(spacing: RadiGuruSpacing.sm) {
                        Text(post.doctor.fullName)
                            .font(RadiGuruTypography.headline)
                            .foregroundColor(.black)
                        
                        if post.doctor.isVerified {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.system(size: 12))
                                .foregroundColor(RadiGuruColors.primary)
                        }
                    }
                    
                    HStack(spacing: RadiGuruSpacing.sm) {
                        Text(post.doctor.speciality)
                            .font(RadiGuruTypography.caption1)
                            .foregroundColor(RadiGuruColors.accent)
                        
                        if let location = post.location {
                            Text("• \(location)")
                                .font(RadiGuruTypography.caption1)
                                .foregroundColor(RadiGuruColors.accent)
                                .lineLimit(1)
                        }
                    }
                }
                
                Spacer()
                
                Menu {
                    Button("Edit Post", action: {})
                    Button("Archive", action: {})
                    Button("Delete Post", role: .destructive, action: {})
                } label: {
                    Image(systemName: "ellipsis")
                        .foregroundColor(.gray)
                }
            }
            .padding(RadiGuruSpacing.lg)
            
            // Post Images
            TabView {
                ForEach(post.images) { image in
                    ZStack {
                        Rectangle()
                            .fill(RadiGuruColors.secondary)
                        
                        VStack {
                            Image(systemName: "photo.fill")
                                .font(.system(size: 40))
                                .foregroundColor(RadiGuruColors.accent)
                        }
                    }
                    .aspectRatio(1, contentMode: .fit)
                }
            }
            .frame(height: 400)
            .tabViewStyle(.page(indexDisplayMode: .automatic))
            
            // Post Stats
            HStack(spacing: RadiGuruSpacing.lg) {
                HStack(spacing: RadiGuruSpacing.sm) {
                    Image(systemName: "heart.fill")
                        .foregroundColor(RadiGuruColors.error)
                    Text("\(post.likesCount)")
                        .font(RadiGuruTypography.caption1)
                }
                
                HStack(spacing: RadiGuruSpacing.sm) {
                    Image(systemName: "bubble.right.fill")
                        .foregroundColor(RadiGuruColors.primary)
                    Text("\(post.commentsCount)")
                        .font(RadiGuruTypography.caption1)
                }
                
                HStack(spacing: RadiGuruSpacing.sm) {
                    Image(systemName: "paperplane.fill")
                        .foregroundColor(RadiGuruColors.primary)
                    Text("\(post.sharesCount)")
                        .font(RadiGuruTypography.caption1)
                }
                
                Spacer()
            }
            .foregroundColor(.black)
            .padding(.horizontal, RadiGuruSpacing.lg)
            .padding(.top, RadiGuruSpacing.md)
            
            // Post Interactions
            HStack(spacing: 0) {
                Button(action: {
                    Task {
                        await feedViewModel.likePost(post.id)
                    }
                }) {
                    HStack(spacing: RadiGuruSpacing.sm) {
                        Image(systemName: post.isLikedByCurrentUser ? "heart.fill" : "heart")
                        Text("Like")
                    }
                    .frame(maxWidth: .infinity)
                    .padding(RadiGuruSpacing.md)
                    .foregroundColor(post.isLikedByCurrentUser ? RadiGuruColors.error : .black)
                }
                
                Divider()
                
                Button(action: {}) {
                    HStack(spacing: RadiGuruSpacing.sm) {
                        Image(systemName: "bubble.right")
                        Text("Comment")
                    }
                    .frame(maxWidth: .infinity)
                    .padding(RadiGuruSpacing.md)
                    .foregroundColor(.black)
                }
                
                Divider()
                
                Button(action: {}) {
                    HStack(spacing: RadiGuruSpacing.sm) {
                        Image(systemName: "paperplane")
                        Text("Share")
                    }
                    .frame(maxWidth: .infinity)
                    .padding(RadiGuruSpacing.md)
                    .foregroundColor(.black)
                }
                
                Divider()
                
                Button(action: {
                    Task {
                        await feedViewModel.savePost(post.id)
                    }
                }) {
                    HStack(spacing: RadiGuruSpacing.sm) {
                        Image(systemName: post.isSavedByCurrentUser ? "bookmark.fill" : "bookmark")
                    }
                    .frame(maxWidth: .infinity)
                    .padding(RadiGuruSpacing.md)
                    .foregroundColor(post.isSavedByCurrentUser ? RadiGuruColors.primary : .black)
                }
            }
            .padding(.top, RadiGuruSpacing.md)
            
            // Post Caption
            VStack(alignment: .leading, spacing: RadiGuruSpacing.sm) {
                Text(post.caption)
                    .font(RadiGuruTypography.body)
                    .foregroundColor(.black)
                    .lineLimit(3)
                
                if !post.hashtags.isEmpty {
                    HStack {
                        ForEach(post.hashtags.prefix(3), id: \.self) { tag in
                            Text(tag)
                                .font(RadiGuruTypography.caption1)
                                .foregroundColor(RadiGuruColors.primary)
                        }
                    }
                }
                
                Text(relativeDate(post.createdAt))
                    .font(RadiGuruTypography.caption2)
                    .foregroundColor(RadiGuruColors.accent)
            }
            .padding(RadiGuruSpacing.lg)
        }
        .background(Color.white)
        .cornerRadius(RadiGuruRadius.lg)
        .shadow(color: RadiGuruColors.border, radius: 4)
        .padding(.horizontal, RadiGuruSpacing.md)
    }
    
    func relativeDate(_ date: Date) -> String {
        let interval = Date().timeIntervalSince(date)
        
        switch interval {
        case 0..<60:
            return "Just now"
        case 60..<3600:
            return "\(Int(interval / 60))m ago"
        case 3600..<86400:
            return "\(Int(interval / 3600))h ago"
        case 86400..<604800:
            return "\(Int(interval / 86400))d ago"
        default:
            return "1w+ ago"
        }
    }
}

// MARK: - Floating Action Button
struct FloatingActionButton: View {
    @Binding var showCreatePost: Bool
    @State private var showMenu = false
    
    var body: some View {
        VStack(spacing: 0) {
            if showMenu {
                VStack(spacing: RadiGuruSpacing.md) {
                    ActionMenuItem(icon: "square.and.arrow.up.fill", label: "Create Post")
                    ActionMenuItem(icon: "photo.fill", label: "Add Story")
                    ActionMenuItem(icon: "play.fill", label: "Create Reel")
                    ActionMenuItem(icon: "video.fill", label: "Go Live")
                    ActionMenuItem(icon: "doc.fill", label: "Upload Case")
                }
                .padding(RadiGuruSpacing.md)
                .background(Color.white)
                .cornerRadius(RadiGuruRadius.lg)
                .shadow(color: RadiGuruColors.border, radius: 8)
                .padding(.bottom, RadiGuruSpacing.lg)
            }
            
            Button(action: { withAnimation(.spring()) { showMenu.toggle() } }) {
                Image(systemName: "plus")
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 56, height: 56)
                    .background(RadiGuruColors.primary)
                    .clipShape(Circle())
                    .shadow(color: RadiGuruColors.primary.opacity(0.5), radius: 8)
            }
        }
    }
}

struct ActionMenuItem: View {
    let icon: String
    let label: String
    
    var body: some View {
        HStack(spacing: RadiGuruSpacing.md) {
            Image(systemName: icon)
                .foregroundColor(RadiGuruColors.primary)
                .frame(width: 30)
            
            Text(label)
                .font(RadiGuruTypography.body)
                .foregroundColor(.black)
            
            Spacer()
        }
    }
}

#Preview {
    HomeFeedView()
        .environmentObject(FeedViewModel())
        .environmentObject(AuthViewModel())
}
