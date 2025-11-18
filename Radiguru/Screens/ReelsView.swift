import SwiftUI

// MARK: - Reels View
struct ReelsView: View {
    @StateObject private var viewModel = ReelViewModel()
    @State private var isMuted = false
    @State private var selectedReelIndex = 0
    
    var body: some View {
        ZStack {
            RadiGuruColors.background.ignoresSafeArea()
            
            if viewModel.isLoading {
                VStack(spacing: RadiGuruSpacing.md) {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: RadiGuruColors.primary))
                    Text("Loading Reels...")
                        .font(RadiGuruTypography.caption1)
                        .foregroundColor(RadiGuruColors.primary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            } else if viewModel.reels.isEmpty {
                VStack(spacing: RadiGuruSpacing.lg) {
                    Image(systemName: "play.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(RadiGuruColors.primary.opacity(0.5))
                    Text("No Reels Available")
                        .font(RadiGuruTypography.headline)
                        .foregroundColor(RadiGuruColors.primary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            } else {
                TabView(selection: $selectedReelIndex) {
                    ForEach(Array(viewModel.reels.enumerated()), id: \.element.id) { index, reel in
                        ReelPlayerView(reel: reel, isMuted: $isMuted)
                            .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .ignoresSafeArea()
                
                // Top Control Bar
                VStack {
                    HStack(spacing: RadiGuruSpacing.lg) {
                        Text("Reels")
                            .font(RadiGuruTypography.title2)
                            .foregroundColor(.white)
                            .fontWeight(.bold)
                        
                        Spacer()
                        
                        Button(action: { 
                            withAnimation(.easeInOut(duration: RadiGuruAnimation.quick)) {
                                isMuted.toggle()
                            }
                        }) {
                            Image(systemName: isMuted ? "speaker.slash.fill" : "speaker.fill")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(width: 40, height: 40)
                                .background(Color.black.opacity(0.4))
                                .clipShape(Circle())
                        }
                    }
                    .padding(RadiGuruSpacing.lg)
                    .background(LinearGradient(
                        gradient: Gradient(colors: [Color.black.opacity(0.5), Color.clear]),
                        startPoint: .top,
                        endPoint: .bottom
                    ))
                    
                    Spacer()
                }
                .ignoresSafeArea()
            }
        }
        .navigationBarHidden(true)
    }
}

struct ReelPlayerView: View {
    let reel: Reel
    @Binding var isMuted: Bool
    @State private var isLiked = false
    @State private var isSaved = false
    @State private var likeAnimation = false
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // Video Background with Gradient
            Rectangle()
                .fill(LinearGradient(
                    gradient: Gradient(colors: [Color.black, Color(red: 0.1, green: 0.1, blue: 0.15)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
            
            // Play Icon Placeholder
            VStack {
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.white.opacity(0.4))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            // Right Side Controls
            VStack(alignment: .trailing, spacing: RadiGuruSpacing.md) {
                Spacer()
                
                VStack(spacing: RadiGuruSpacing.lg) {
                    // Like Button
                    Button(action: {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                            isLiked.toggle()
                            likeAnimation = true
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            likeAnimation = false
                        }
                    }) {
                        VStack(spacing: RadiGuruSpacing.xs) {
                            Image(systemName: isLiked ? "heart.fill" : "heart")
                                .font(.system(size: 24, weight: .semibold))
                                .scaleEffect(likeAnimation ? 1.2 : 1.0)
                            Text("\(reel.likesCount)")
                                .font(RadiGuruTypography.caption2)
                        }
                        .foregroundColor(isLiked ? RadiGuruColors.error : .white)
                        .transition(.scale)
                    }
                    
                    // Comment Button
                    Button(action: {}) {
                        VStack(spacing: RadiGuruSpacing.xs) {
                            Image(systemName: "bubble.right")
                                .font(.system(size: 24, weight: .semibold))
                            Text("\(reel.commentsCount)")
                                .font(RadiGuruTypography.caption2)
                        }
                        .foregroundColor(.white)
                    }
                    .transition(.scale)
                    
                    // Share Button
                    Button(action: {}) {
                        VStack(spacing: RadiGuruSpacing.xs) {
                            Image(systemName: "paperplane")
                                .font(.system(size: 24, weight: .semibold))
                            Text("\(reel.sharesCount)")
                                .font(RadiGuruTypography.caption2)
                        }
                        .foregroundColor(.white)
                    }
                    .transition(.scale)
                    
                    // Save Button
                    Button(action: {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                            isSaved.toggle()
                        }
                    }) {
                        VStack(spacing: RadiGuruSpacing.xs) {
                            Image(systemName: isSaved ? "bookmark.fill" : "bookmark")
                                .font(.system(size: 24, weight: .semibold))
                                .scaleEffect(isSaved ? 1.15 : 1.0)
                            Text("Save")
                                .font(RadiGuruTypography.caption2)
                        }
                        .foregroundColor(.white)
                    }
                    .transition(.scale)
                }
                .padding(.bottom, RadiGuruSpacing.lg)
            }
            .padding(.trailing, RadiGuruSpacing.md)
            .frame(maxHeight: .infinity, alignment: .center)
            
            // Bottom Info Card
            VStack(alignment: .leading, spacing: RadiGuruSpacing.md) {
                HStack(spacing: RadiGuruSpacing.md) {
                    // Profile Circle with Gradient
                    Circle()
                        .fill(LinearGradient(
                            gradient: Gradient(colors: [RadiGuruColors.primary, RadiGuruColors.accent]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ))
                        .frame(width: 44, height: 44)
                        .overlay(
                            Text(reel.doctor.fullName.prefix(1))
                                .font(RadiGuruTypography.headline)
                                .foregroundColor(.white)
                        )
                    
                    VStack(alignment: .leading, spacing: RadiGuruSpacing.xs) {
                        Text(reel.doctor.fullName)
                            .font(RadiGuruTypography.headline)
                            .foregroundColor(.white)
                        
                        HStack(spacing: RadiGuruSpacing.sm) {
                            Text(reel.doctor.speciality)
                                .font(RadiGuruTypography.caption1)
                                .foregroundColor(.white.opacity(0.8))
                            
                            Button(action: {}) {
                                Text("Follow")
                                    .font(RadiGuruTypography.caption1)
                                    .fontWeight(.semibold)
                                    .foregroundColor(RadiGuruColors.primary)
                                    .padding(.vertical, 4)
                                    .padding(.horizontal, RadiGuruSpacing.md)
                                    .background(Color.white)
                                    .cornerRadius(RadiGuruRadius.md)
                            }
                        }
                    }
                    
                    Spacer()
                }
                
                Text(reel.caption)
                    .font(RadiGuruTypography.body)
                    .foregroundColor(.white)
                    .lineLimit(2)
                
                if !reel.hashtags.isEmpty {
                    HStack(spacing: RadiGuruSpacing.sm) {
                        ForEach(reel.hashtags.prefix(2), id: \.self) { tag in
                            Text(tag)
                                .font(RadiGuruTypography.caption2)
                                .foregroundColor(RadiGuruColors.accent)
                        }
                    }
                }
            }
            .padding(RadiGuruSpacing.lg)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.black.opacity(0),
                        Color.black.opacity(0.7)
                    ]),
                    startPoint: .center,
                    endPoint: .bottom
                )
            )
        }
        .ignoresSafeArea()
    }
}

#Preview {
    ReelsView()
}
