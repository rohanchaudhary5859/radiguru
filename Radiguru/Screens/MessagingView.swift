import SwiftUI

// MARK: - Messaging View
struct MessagingView: View {
    @EnvironmentObject var viewModel: MessagingViewModel
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            ZStack {
                RadiGuruColors.background.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header
                    HStack {
                        Text("Messages")
                            .font(RadiGuruTypography.title2)
                            .foregroundColor(RadiGuruColors.primary)
                        
                        Spacer()
                        
                        NavigationLink(destination: Text("New Message")) {
                            Image(systemName: "pencil.circle.fill")
                                .foregroundColor(RadiGuruColors.primary)
                                .font(.system(size: 20))
                        }
                    }
                    .padding(RadiGuruSpacing.lg)
                    .background(Color.white)
                    .shadow(color: RadiGuruColors.border, radius: 2)
                    
                    // Search
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(RadiGuruColors.accent)
                        
                        TextField("Search conversations", text: $searchText)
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
                    
                    // Chat List
                    if viewModel.chats.isEmpty {
                        VStack(spacing: RadiGuruSpacing.md) {
                            Image(systemName: "message.circle")
                                .font(.system(size: 50))
                                .foregroundColor(RadiGuruColors.accent)
                            
                            Text("No Messages Yet")
                                .font(RadiGuruTypography.headline)
                                .foregroundColor(RadiGuruColors.primary)
                            
                            Text("Start a conversation with a doctor")
                                .font(RadiGuruTypography.body)
                                .foregroundColor(RadiGuruColors.accent)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        ScrollView {
                            VStack(spacing: RadiGuruSpacing.sm) {
                                ForEach(viewModel.chats) { chat in
                                    ChatListItemView(chat: chat)
                                }
                            }
                            .padding(RadiGuruSpacing.md)
                        }
                    }
                }
            }
            .navigationBarHidden(true)
        }
        .navigationViewStyle(.stack)
        .onAppear {
            viewModel.loadChats()
        }
    }
}

struct ChatListItemView: View {
    let chat: Chat
    
    var body: some View {
        NavigationLink(destination: ChatDetailView(chat: chat)) {
            HStack(spacing: RadiGuruSpacing.md) {
                Circle()
                    .fill(RadiGuruColors.primary)
                    .frame(width: 50, height: 50)
                
                VStack(alignment: .leading, spacing: RadiGuruSpacing.xs) {
                    HStack {
                        Text(chat.isGroup ? chat.groupName ?? "Group" : chat.participants.first?.fullName ?? "")
                            .font(RadiGuruTypography.headline)
                            .foregroundColor(.black)
                        
                        Spacer()
                        
                        Text("Now")
                            .font(RadiGuruTypography.caption2)
                            .foregroundColor(RadiGuruColors.accent)
                    }
                    
                    Text(chat.lastMessage?.id ?? "No messages yet")
                        .font(RadiGuruTypography.body)
                        .foregroundColor(RadiGuruColors.accent)
                        .lineLimit(1)
                }
                
                if chat.unreadCount > 0 {
                    ZStack {
                        Circle()
                            .fill(RadiGuruColors.primary)
                        
                        Text("\(chat.unreadCount)")
                            .font(RadiGuruTypography.caption2)
                            .foregroundColor(.white)
                    }
                    .frame(width: 24, height: 24)
                }
            }
            .padding(RadiGuruSpacing.md)
            .background(Color.white)
            .cornerRadius(RadiGuruRadius.lg)
        }
    }
}

struct ChatDetailView: View {
    let chat: Chat
    @EnvironmentObject var viewModel: MessagingViewModel
    @State private var messageText = ""
    
    var body: some View {
        VStack {
            Text("Chat Detail")
                .font(RadiGuruTypography.title2)
                .foregroundColor(RadiGuruColors.primary)
            
            Spacer()
            
            HStack {
                TextField("Type a message...", text: $messageText)
                    .padding(RadiGuruSpacing.md)
                    .background(Color.white)
                    .cornerRadius(RadiGuruRadius.lg)
                
                Button(action: {}) {
                    Image(systemName: "paperplane.fill")
                        .foregroundColor(RadiGuruColors.primary)
                }
            }
            .padding(RadiGuruSpacing.lg)
        }
        .background(RadiGuruColors.background.ignoresSafeArea())
        .onAppear {
            viewModel.loadMessagesForChat(chat.id)
        }
    }
}

#Preview {
    MessagingView()
        .environmentObject(MessagingViewModel())
}
