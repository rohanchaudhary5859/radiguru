import SwiftUI
import Combine

class MessagingViewModel: ObservableObject {
    @Published var chats: [Chat] = []
    @Published var selectedChat: Chat?
    @Published var messages: [Message] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    init() {
        loadChats()
    }
    
    func loadChats() {
        isLoading = true
        // TODO: API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.chats = Self.mockChats()
            self.isLoading = false
        }
    }
    
    func loadMessagesForChat(_ chatId: String) {
        isLoading = true
        // TODO: API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.messages = Self.mockMessages(for: chatId)
            self.isLoading = false
        }
    }
    
    func sendMessage(_ content: MessageContent, toChatId: String) async {
        let message = Message(
            id: UUID().uuidString,
            chatId: toChatId,
            senderId: "current_user",
            sender: Doctor(
                id: "current_user",
                fullName: "Current Doctor",
                email: "current@radiguru.com",
                phone: "",
                medicalRegistrationNumber: "",
                speciality: "",
                hospital: "",
                profileImageURL: nil,
                bio: "",
                isVerified: false,
                degrees: [],
                followerCount: 0,
                followingCount: 0,
                postCount: 0,
                profileLink: nil,
                isActivityStatusEnabled: true,
                isOnline: true,
                lastSeenAt: Date(),
                createdAt: Date(),
                updatedAt: Date()
            ),
            content: content,
            readBy: [],
            reactions: [:],
            createdAt: Date(),
            updatedAt: Date(),
            isVanished: false
        )
        
        DispatchQueue.main.async {
            self.messages.append(message)
        }
    }
    
    func markAsRead(_ messageId: String) async {
        // TODO: API call
    }
    
    func deleteMessage(_ messageId: String) async {
        DispatchQueue.main.async {
            self.messages.removeAll { $0.id == messageId }
        }
    }
    
    func addReactionToMessage(_ messageId: String, emoji: String) async {
        if let index = messages.firstIndex(where: { $0.id == messageId }) {
            DispatchQueue.main.async {
                if self.messages[index].reactions[emoji] == nil {
                    self.messages[index].reactions[emoji] = []
                }
                self.messages[index].reactions[emoji]?.append("current_user_id")
            }
        }
    }
    
    static func mockChats() -> [Chat] {
        return [
            Chat(
                id: "chat_001",
                participantIds: ["current_user", "doc_001"],
                participants: [],
                lastMessage: nil,
                unreadCount: 2,
                isGroup: false,
                groupName: nil,
                groupImageURL: nil,
                createdAt: Date(),
                updatedAt: Date()
            )
        ]
    }
    
    static func mockMessages(for chatId: String) -> [Message] {
        return [
            Message(
                id: "msg_001",
                chatId: chatId,
                senderId: "doc_001",
                sender: Doctor(
                    id: "doc_001",
                    fullName: "Dr. Sarah Johnson",
                    email: "sarah@radiguru.com",
                    phone: "+1234567890",
                    medicalRegistrationNumber: "MRN123456",
                    speciality: "Cardiology",
                    hospital: "City Medical Center",
                    profileImageURL: nil,
                    bio: "Cardiac specialist",
                    isVerified: true,
                    degrees: ["MD", "MRCP"],
                    followerCount: 1250,
                    followingCount: 340,
                    postCount: 145,
                    profileLink: nil,
                    isActivityStatusEnabled: true,
                    isOnline: true,
                    lastSeenAt: Date(),
                    createdAt: Date(),
                    updatedAt: Date()
                ),
                content: .text(text: "Hi! Check out my latest case study", mentions: []),
                readBy: ["current_user"],
                reactions: [:],
                createdAt: Date(timeIntervalSinceNow: -3600),
                updatedAt: Date(timeIntervalSinceNow: -3600),
                isVanished: false
            )
        ]
    }
}
