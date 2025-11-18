import SwiftUI

// MARK: - Notifications View
struct NotificationsView: View {
    @Environment(\.presentationMode) var presentationMode
    @StateObject private var viewModel = NotificationViewModel()
    
    var body: some View {
        ZStack {
            RadiGuruColors.background.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: { presentationMode.wrappedValue.dismiss() }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(RadiGuruColors.primary)
                    }
                    
                    Text("Notifications")
                        .font(RadiGuruTypography.title2)
                        .foregroundColor(RadiGuruColors.primary)
                    
                    Spacer()
                }
                .padding(RadiGuruSpacing.lg)
                .background(Color.white)
                .shadow(color: RadiGuruColors.border, radius: 2)
                
                if viewModel.notifications.isEmpty {
                    VStack(spacing: RadiGuruSpacing.md) {
                        Image(systemName: "bell.slash")
                            .font(.system(size: 50))
                            .foregroundColor(RadiGuruColors.accent)
                        
                        Text("No Notifications")
                            .font(RadiGuruTypography.headline)
                            .foregroundColor(RadiGuruColors.primary)
                        
                        Text("You're all caught up!")
                            .font(RadiGuruTypography.body)
                            .foregroundColor(RadiGuruColors.accent)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView {
                        VStack(spacing: RadiGuruSpacing.sm) {
                            ForEach(viewModel.notifications) { notification in
                                NotificationItemView(
                                    notification: notification,
                                    onTap: {
                                        Task {
                                            await viewModel.markAsRead(notification.id)
                                        }
                                    }
                                )
                            }
                        }
                        .padding(RadiGuruSpacing.md)
                    }
                }
            }
        }
        .navigationBarHidden(true)
    }
}

struct NotificationItemView: View {
    let notification: Notification
    let onTap: () -> Void
    
    var body: some View {
        HStack(spacing: RadiGuruSpacing.md) {
            Circle()
                .fill(RadiGuruColors.primary)
                .frame(width: 45, height: 45)
                .overlay(
                    Image(systemName: iconForType(notification.type))
                        .foregroundColor(.white)
                        .font(.system(size: 18))
                )
            
            VStack(alignment: .leading, spacing: RadiGuruSpacing.xs) {
                Text(notification.title)
                    .font(RadiGuruTypography.headline)
                    .foregroundColor(.black)
                
                Text(notification.body)
                    .font(RadiGuruTypography.body)
                    .foregroundColor(RadiGuruColors.accent)
                    .lineLimit(2)
            }
            
            Spacer()
            
            VStack(spacing: RadiGuruSpacing.sm) {
                if !notification.isRead {
                    Circle()
                        .fill(RadiGuruColors.primary)
                        .frame(width: 8, height: 8)
                }
                
                Text("Now")
                    .font(RadiGuruTypography.caption2)
                    .foregroundColor(RadiGuruColors.accent)
            }
        }
        .padding(RadiGuruSpacing.md)
        .background(notification.isRead ? Color.white.opacity(0.5) : Color.white)
        .cornerRadius(RadiGuruRadius.md)
        .onTapGesture(perform: onTap)
    }
    
    func iconForType(_ type: NotificationType) -> String {
        switch type {
        case .like: return "heart.fill"
        case .comment: return "bubble.right.fill"
        case .mention: return "at"
        case .follow: return "person.badge.plus"
        case .storyReaction: return "smiley"
        case .followRequest: return "person.fill.questionmark"
        case .verificationUpdate: return "checkmark.seal.fill"
        case .caseCollaboration: return "handshake.fill"
        case .savedCaseReminder: return "bookmark.fill"
        case .liveEvent: return "play.circle.fill"
        case .directMessage: return "message.fill"
        case .storyReply: return "bubble.left.fill"
        }
    }
}

#Preview {
    NotificationsView()
}
