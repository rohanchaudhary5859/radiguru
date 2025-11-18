import SwiftUI
import Combine

class NotificationViewModel: ObservableObject {
    @Published var notifications: [Notification] = []
    @Published var isLoading = false
    @Published var unreadCount = 0
    
    init() {
        loadNotifications()
    }
    
    func loadNotifications() {
        isLoading = true
        // TODO: API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.notifications = Self.mockNotifications()
            self.unreadCount = self.notifications.filter { !$0.isRead }.count
            self.isLoading = false
        }
    }
    
    func markAsRead(_ notificationId: String) async {
        if let index = notifications.firstIndex(where: { $0.id == notificationId }) {
            DispatchQueue.main.async {
                self.notifications[index].isRead = true
                self.unreadCount = self.notifications.filter { !$0.isRead }.count
            }
        }
    }
    
    func deleteNotification(_ notificationId: String) async {
        DispatchQueue.main.async {
            self.notifications.removeAll { $0.id == notificationId }
        }
    }
    
    static func mockNotifications() -> [Notification] {
        return [
            Notification(
                id: "notif_001",
                userId: "current_user",
                type: .like,
                title: "Dr. Michael Chen liked your post",
                body: "Your cardiac intervention case received a like",
                imageURL: nil,
                actionData: nil,
                isRead: false,
                createdAt: Date(timeIntervalSinceNow: -1800)
            )
        ]
    }
}
