import SwiftUI

// MARK: - Tab Bar View
struct TabBarView: View {
    @State private var selectedTab = 0
    @EnvironmentObject var authViewModel: AuthViewModel
    
    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selectedTab) {
                // Home Feed
                HomeFeedView()
                    .tabItem {
                        Image(systemName: selectedTab == 0 ? "house.fill" : "house")
                        Text("Home")
                    }
                    .tag(0)
                
                // Explore
                ExploreView()
                    .tabItem {
                        Image(systemName: selectedTab == 1 ? "sparkles" : "sparkles")
                        Text("Explore")
                    }
                    .tag(1)
                
                // Reels
                ReelsView()
                    .tabItem {
                        Image(systemName: selectedTab == 2 ? "play.square.fill" : "play.square")
                        Text("Reels")
                    }
                    .tag(2)
                
                // Messages
                MessagingView()
                    .tabItem {
                        Image(systemName: selectedTab == 3 ? "message.fill" : "message")
                        Text("Messages")
                    }
                    .tag(3)
                
                // Profile
                ProfileView()
                    .tabItem {
                        Image(systemName: selectedTab == 4 ? "person.fill" : "person")
                        Text("Profile")
                    }
                    .tag(4)
            }
            .tint(RadiGuruColors.primary)
        }
    }
}

#Preview {
    TabBarView()
        .environmentObject(AuthViewModel())
        .environmentObject(FeedViewModel())
        .environmentObject(MessagingViewModel())
}
