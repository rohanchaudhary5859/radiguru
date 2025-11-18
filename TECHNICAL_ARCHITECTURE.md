# RadiGuru - Technical Architecture & Setup Guide

## 📐 Project Structure

```
Radiguru/
├── App/
│   └── RadiGuruApp.swift                 # App entry point & root view
├── Screens/
│   ├── TabBarView.swift                  # Main tab navigation
│   ├── HomeFeedView.swift                # Feed & stories
│   ├── ExploreView.swift                 # Discovery & search
│   ├── ReelsView.swift                   # Vertical video player
│   ├── MessagingView.swift               # Direct messaging
│   ├── ProfileView.swift                 # User profile
│   ├── CreatePostView.swift              # Post creation
│   ├── LoginView.swift                   # Authentication
│   ├── SignupView.swift                  # Registration (3-step)
│   ├── ForgotPasswordView.swift          # Password recovery
│   ├── SearchView.swift                  # Smart search
│   ├── NotificationsView.swift           # Activity notifications
│   ├── SettingsView.swift                # App settings
│   └── LiveView.swift                    # Live sessions
├── Models/
│   ├── User.swift                        # Doctor, Authentication
│   ├── Post.swift                        # Posts, Comments, Likes
│   ├── Story.swift                       # Stories, Highlights
│   ├── Message.swift                     # Messaging system
│   ├── Reel.swift                        # Video content
│   ├── Live.swift                        # Live streaming
│   ├── Notification.swift                # Notification types
│   └── Analytics.swift                   # User analytics
├── ViewModels/
│   ├── AuthViewModel.swift               # Login/Signup logic
│   ├── FeedViewModel.swift               # Feed management
│   ├── ExploreViewModel.swift            # Discovery logic
│   ├── ReelViewModel.swift               # Reel management
│   ├── MessagingViewModel.swift          # Chat logic
│   ├── ProfileViewModel.swift            # Profile logic
│   └── NotificationViewModel.swift       # Notifications
├── Networking/
│   ├── APIClient.swift                   # API communication
│   ├── AuthInterceptor.swift             # Token management
│   └── SocketManager.swift               # WebSocket (real-time)
├── Components/
│   ├── Buttons.swift                     # Reusable buttons
│   ├── Cards.swift                       # Post/user cards
│   ├── Inputs.swift                      # Text fields
│   └── Modals.swift                      # Dialog components
├── Utilities/
│   ├── Constants.swift                   # Design system
│   ├── Extensions.swift                  # Utility extensions
│   ├── Formatters.swift                  # Date/time formatting
│   └── Validators.swift                  # Input validation
└── Resources/
    ├── Strings.swift                     # Localizable strings
    ├── Colors.swift                      # Color assets
    └── Images.swift                      # Image assets
```

## 🏗️ Architecture Pattern: MVVM + Repository

### Data Flow
```
View (SwiftUI)
    ↓ (User Input)
ViewModel (State Management)
    ↓ (Data Request)
Repository (Data Logic)
    ├─ Remote (API)
    └─ Local (Cache)
    ↓ (Model)
Model (Data)
```

### MVVM Benefits for RadiGuru
- **Separation of Concerns:** UI separate from business logic
- **Testability:** ViewModels can be unit tested
- **Reusability:** Shared ViewModels across multiple views
- **State Management:** @Published properties for reactive updates

## 🔌 API Integration

### Backend Endpoints (RESTful)

```
Authentication:
  POST   /api/auth/login              → AuthResponse
  POST   /api/auth/signup             → AuthResponse
  POST   /api/auth/refresh-token      → { token, expiresIn }
  POST   /api/auth/forgot-password    → { success }
  POST   /api/auth/verify-otp         → { success }

Users:
  GET    /api/users/{id}              → Doctor
  PUT    /api/users/{id}              → Doctor (updated)
  GET    /api/users/{id}/analytics    → Analytics
  POST   /api/users/{id}/follow       → { success }
  DELETE /api/users/{id}/follow       → { success }

Posts:
  GET    /api/posts/feed              → [Post] (paginated)
  POST   /api/posts                   → Post (created)
  GET    /api/posts/{id}              → Post
  PUT    /api/posts/{id}              → Post (updated)
  DELETE /api/posts/{id}              → { success }
  POST   /api/posts/{id}/like         → Like
  DELETE /api/posts/{id}/like         → { success }
  POST   /api/posts/{id}/save         → { success }
  DELETE /api/posts/{id}/save         → { success }
  POST   /api/posts/{id}/comments     → Comment
  GET    /api/posts/{id}/comments     → [Comment]

Stories:
  POST   /api/stories                 → Story (created)
  GET    /api/stories/feed            → [Story]
  POST   /api/stories/{id}/view       → { success }
  POST   /api/stories/{id}/reaction   → StoryReaction

Messages:
  GET    /api/chats                   → [Chat]
  GET    /api/chats/{id}/messages     → [Message]
  POST   /api/chats/{id}/messages     → Message (sent)
  PUT    /api/messages/{id}           → Message (updated)
  DELETE /api/messages/{id}           → { success }
  POST   /api/messages/{id}/reactions → { success }

Reels:
  GET    /api/reels/feed              → [Reel]
  POST   /api/reels                   → Reel (created)
  POST   /api/reels/{id}/like         → Like
  POST   /api/reels/{id}/save         → { success }

Notifications:
  GET    /api/notifications           → [Notification]
  PUT    /api/notifications/{id}/read → { success }
  DELETE /api/notifications/{id}      → { success }

Search:
  GET    /api/search?q=query&type=type → SearchResults
```

### API Request/Response Format

**Request Headers:**
```
Authorization: Bearer {token}
Content-Type: application/json
User-Agent: RadiGuru-iOS/{version}
```

**Response Format:**
```json
{
  "success": true,
  "data": { /* payload */ },
  "error": null,
  "timestamp": "2025-11-16T10:30:00Z"
}
```

**Error Response:**
```json
{
  "success": false,
  "data": null,
  "error": {
    "code": "AUTHENTICATION_FAILED",
    "message": "Invalid credentials",
    "details": null
  },
  "timestamp": "2025-11-16T10:30:00Z"
}
```

## 🔐 Authentication Flow

### JWT Token Management
```swift
// Access Token: 1 hour expiry
// Refresh Token: 30 days expiry
// Stored in Keychain

struct AuthToken {
    let accessToken: String
    let refreshToken: String
    let expiresIn: TimeInterval
}
```

### Token Refresh Interceptor
```swift
// Automatic token refresh on 401 response
APIClient:
  Request → Check token expiry
            ├─ If valid: Send request
            └─ If expired: Refresh token → Retry request
  Response: Return data or error
```

## 🗄️ Local Data Persistence

### Core Data Models
```
Doctor (Entity)
  ├─ id (UUID, primary key)
  ├─ fullName (String)
  ├─ speciality (String)
  ├─ isVerified (Boolean)
  └─ lastUpdated (Date)

Post (Entity)
  ├─ id (UUID)
  ├─ doctorId (UUID)
  ├─ caption (String)
  ├─ images (Binary - JSON)
  ├─ isLiked (Boolean)
  ├─ isSaved (Boolean)
  └─ createdAt (Date)

Chat (Entity)
  ├─ id (UUID)
  ├─ participantIds (Binary - JSON array)
  ├─ lastMessage (String)
  └─ unreadCount (Int)

Message (Entity)
  ├─ id (UUID)
  ├─ chatId (UUID)
  ├─ content (String)
  ├─ isRead (Boolean)
  └─ createdAt (Date)
```

### Caching Strategy
- **Memory Cache:** Recent posts (LRU, max 100)
- **Disk Cache:** Images (max 500MB)
- **API Cache:** TTL-based (5-10 minutes)
- **Offline Queue:** Failed requests stored for retry

## 🔄 Real-Time Features

### WebSocket Integration (Socket.IO)
```
Connected Events:
  - message:new          → Instant message delivery
  - notification:new     → Real-time activity
  - user:online          → Activity status
  - story:viewed         → Story view count
  - post:liked           → Engagement notifications

Auto-reconnect: Exponential backoff (1s → 30s)
Heartbeat: 30-second ping/pong
Fallback: Polling if WebSocket unavailable
```

## 📊 State Management Pattern

### ViewModel Example (FeedViewModel)
```swift
class FeedViewModel: ObservableObject {
    @Published var posts: [Post] = []        // UI state
    @Published var isLoading = false         // Loading state
    @Published var errorMessage: String?     // Error state
    
    private let repository: PostRepository   // Data layer
    
    func loadPosts() {
        isLoading = true
        Task {
            do {
                posts = try await repository.fetchFeed()
                isLoading = false
            } catch {
                errorMessage = error.localizedDescription
                isLoading = false
            }
        }
    }
}
```

### Binding Pattern in Views
```swift
@EnvironmentObject var viewModel: FeedViewModel

Button("Like") {
    Task {
        await viewModel.likePost(postId)  // Async mutation
    }
}

.onChange(of: viewModel.posts) { newPosts in
    // Reactive update
}
```

## 🎨 SwiftUI Best Practices in RadiGuru

### 1. Composition
```swift
// ✅ Good: Extracted, reusable components
struct PostHeaderView: View {
    let doctor: Doctor
    var body: some View { /* ... */ }
}

struct PostCardView: View {
    let post: Post
    var body: some View {
        VStack {
            PostHeaderView(doctor: post.doctor)
            PostImageCarousel(images: post.images)
        }
    }
}

// ❌ Avoid: Monolithic views
struct FeedView: View {
    var body: some View {
        // 500 lines of code...
    }
}
```

### 2. Performance (List + LazyVStack)
```swift
// ✅ Efficient: Lazy loading with onAppear
LazyVStack {
    ForEach(viewModel.posts) { post in
        PostCardView(post: post)
            .onAppear {
                if shouldLoadMore(post) {
                    viewModel.loadMorePosts()
                }
            }
    }
}

// ❌ Avoid: Loading all items upfront
VStack {
    ForEach(allPosts) { post in
        PostCardView(post: post)
    }
}
```

### 3. State Management
```swift
// ✅ Good: Single source of truth
@StateObject private var viewModel = FeedViewModel()

// ✅ Good: Pass only needed data
PostCardView(post: post, onLike: {
    Task { await viewModel.likePost(post.id) }
})

// ❌ Avoid: Multiple @State variables
@State var posts: [Post] = []
@State var likes: [String: Int] = [:]
@State var saves: [String: Bool] = [:]
// ↑ Difficult to keep in sync
```

## 🧪 Testing Strategy

### Unit Tests (ViewModels)
```swift
class FeedViewModelTests: XCTestCase {
    func testLoadFeedSuccess() async {
        let viewModel = FeedViewModel()
        await viewModel.loadFeed()
        XCTAssertEqual(viewModel.posts.count, 10)
        XCTAssertFalse(viewModel.isLoading)
    }
    
    func testLikePost() async {
        let viewModel = FeedViewModel()
        let postId = "post_001"
        await viewModel.likePost(postId)
        XCTAssertTrue(viewModel.posts.first?.isLikedByCurrentUser ?? false)
    }
}
```

### UI Tests (SwiftUI)
```swift
class LoginUITests: XCTestCase {
    func testLoginFlow() {
        let app = XCUIApplication()
        app.launch()
        
        let emailField = app.textFields["emailInput"]
        emailField.tap()
        emailField.typeText("doctor@example.com")
        
        let passwordField = app.secureTextFields["passwordInput"]
        passwordField.tap()
        passwordField.typeText("Password123!")
        
        app.buttons["signInButton"].tap()
        
        XCTAssertTrue(app.tabBars.exists)  // Feed loaded
    }
}
```

## 📦 Dependencies & Frameworks

### Native iOS Frameworks
```swift
import SwiftUI           // UI framework
import Foundation        // Core utilities
import Combine           // Reactive programming
import CoreData          // Local persistence
import AVFoundation      // Video/Audio
import Photos            // Photo library
import WebKit            // Web content
import MapKit            // Location services
```

### Recommended Third-Party Packages (via SPM)
```swift
// Networking
.package(url: "https://github.com/Alamofire/Alamofire", from: "5.0")

// Image loading & caching
.package(url: "https://github.com/SDWebImage/SDWebImage", from: "5.0")

// JSON decoding
.package(url: "https://github.com/flight-school/AnyCodable", from: "0.4")

// Logging
.package(url: "https://github.com/apple/swift-log", from: "1.4")

// Keychain
.package(url: "https://github.com/kishikawakatsumi/KeychainAccess", from: "4.2")

// WebSocket
.package(url: "https://github.com/daltoniam/Starscream", from: "4.0")
```

## 🚀 Build & Run

### Prerequisites
```bash
Xcode 14.0+
iOS 14.0+ (minimum)
Swift 5.7+
CocoaPods or SPM
```

### Setup Instructions
```bash
# 1. Clone repository
git clone https://github.com/yourusername/radiguru.git
cd radiguru

# 2. Install dependencies (if using CocoaPods)
pod install

# 3. Open Xcode
open Radiguru.xcworkspace

# 4. Select target & scheme
# Target: Radiguru
# Scheme: Radiguru
# Destination: iPhone 14 Pro (or your device)

# 5. Build & Run
Cmd + R
```

### Run Configuration
```
Scheme: Radiguru
Configuration: Debug (development) / Release (production)
Architecture: arm64
Minimum Deployment: iOS 14.0
```

## 🔧 Configuration & Environment Variables

### Development
```swift
let API_BASE_URL = "https://api-dev.radiguru.com"
let SOCKET_URL = "wss://socket-dev.radiguru.com"
let ENVIRONMENT = "development"
let LOG_LEVEL = "debug"
```

### Production
```swift
let API_BASE_URL = "https://api.radiguru.com"
let SOCKET_URL = "wss://socket.radiguru.com"
let ENVIRONMENT = "production"
let LOG_LEVEL = "error"
```

## 📱 iOS Capabilities Required

```xml
<!-- Info.plist -->
<dict>
    <key>NSCameraUsageDescription</key>
    <string>RadiGuru needs access to your camera for photos and video.</string>
    
    <key>NSPhotoLibraryUsageDescription</key>
    <string>RadiGuru needs access to your photo library.</string>
    
    <key>NSPhotoLibraryAddOnlyUsageDescription</key>
    <string>RadiGuru needs permission to save photos.</string>
    
    <key>NSMicrophoneUsageDescription</key>
    <string>RadiGuru needs access to microphone for voice notes.</string>
    
    <key>NSLocationWhenInUseUsageDescription</key>
    <string>RadiGuru uses your location for hospital/clinic tagging.</string>
    
    <key>UIRequiredDeviceCapabilities</key>
    <array>
        <string>armv64</string>
        <string>wifi</string>
    </array>
</dict>
```

---

**Document Version:** 1.0
**Last Updated:** November 16, 2025
**Status:** Development Ready
