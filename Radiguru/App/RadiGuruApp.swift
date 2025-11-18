import SwiftUI

@main
struct RadiGuruApp: App {
    @State private var isLoggedIn = false
    @State private var showSplash = true
    
    var body: some Scene {
        WindowGroup {
            if showSplash {
                SplashScreen(showSplash: $showSplash)
            } else if isLoggedIn {
                TabBarView()
                    .environmentObject(AuthViewModel())
                    .environmentObject(FeedViewModel())
                    .environmentObject(MessagingViewModel())
            } else {
                LoginView(isLoggedIn: $isLoggedIn)
            }
        }
    }
}
