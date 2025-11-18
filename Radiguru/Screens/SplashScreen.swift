import SwiftUI

// MARK: - Splash Screen
struct SplashScreen: View {
    @Binding var showSplash: Bool
    @State private var isAnimating = false
    
    var body: some View {
        ZStack {
            RadiGuruColors.secondary.ignoresSafeArea()
            
            VStack(spacing: RadiGuruSpacing.xxl) {
                VStack(spacing: RadiGuruSpacing.lg) {
                    Image(systemName: "heart.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(RadiGuruColors.primary)
                        .scaleEffect(isAnimating ? 1.0 : 0.5)
                        .opacity(isAnimating ? 1.0 : 0.3)
                    
                    VStack(spacing: RadiGuruSpacing.sm) {
                        Text("RadiGuru")
                            .font(RadiGuruTypography.largeTitle)
                            .foregroundColor(RadiGuruColors.primary)
                        
                        Text("Where Doctors Connect.")
                            .font(RadiGuruTypography.headline)
                            .foregroundColor(RadiGuruColors.accent)
                    }
                }
                .padding(.top, RadiGuruSpacing.xxl)
                
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: RadiGuruAnimation.medium)) {
                isAnimating = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + RadiGuruAnimation.slow) {
                withAnimation(.easeInOut(duration: RadiGuruAnimation.standard)) {
                    showSplash = false
                }
            }
        }
    }
}

#Preview {
    @State var showSplash = true
    return SplashScreen(showSplash: $showSplash)
}
