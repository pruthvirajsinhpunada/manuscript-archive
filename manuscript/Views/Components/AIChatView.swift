//
//  AIChatView.swift
//  manuscript
//
//  Created by Claude on 10/12/25.
//

import SwiftUI

struct AIChatView: View {
    @StateObject private var ollamaService = OllamaService.shared
    @State private var messageText = ""
    @State private var showError = false
    @State private var errorMessage = ""
    
    // Optional context for manuscript-specific chat
    var manuscriptContext: String?
    var collectionName: String?
    var onDismiss: (() -> Void)?
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            headerView
            
            // Chat messages
            chatMessagesView
            
            // Input area
            inputAreaView
        }
        .background(AppColors.pageBackground)
        .alert("Error", isPresented: $showError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(errorMessage)
        }
    }
    
    // MARK: - Header
    private var headerView: some View {
        HStack {
            if let onDismiss = onDismiss {
                Button(action: onDismiss) {
                    Image(systemName: "xmark")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(AppColors.primaryText)
                        .padding(10)
                        .background(Color.gray.opacity(0.1))
                        .clipShape(Circle())
                }
            }
            
            Spacer()
            
            VStack(spacing: 2) {
                HStack(spacing: 8) {
                    Image(systemName: "sparkles")
                        .font(.system(size: 18))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [AppColors.purpleAccent, AppColors.tealAccent],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                    Text("AI Assistant")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(AppColors.primaryText)
                }
                
                if ollamaService.isLoading {
                    Text("Thinking...")
                        .font(.system(size: 12))
                        .foregroundColor(AppColors.secondaryText)
                }
            }
            
            Spacer()
            
            // Clear chat button
            Button(action: {
                ollamaService.clearHistory()
            }) {
                Image(systemName: "trash")
                    .font(.system(size: 14))
                    .foregroundColor(AppColors.secondaryText)
                    .padding(10)
                    .background(Color.gray.opacity(0.1))
                    .clipShape(Circle())
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(AppColors.cardBackground)
        .overlay(
            Rectangle()
                .fill(Color.gray.opacity(0.15))
                .frame(height: 1),
            alignment: .bottom
        )
    }
    
    // MARK: - Chat Messages
    private var chatMessagesView: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(spacing: 16) {
                    // Welcome message if no chat history
                    if ollamaService.chatHistory.isEmpty {
                        welcomeView
                    }
                    
                    // Chat messages
                    ForEach(ollamaService.chatHistory) { message in
                        MessageBubbleView(message: message)
                            .id(message.id)
                    }
                    
                    // Loading indicator
                    if ollamaService.isLoading {
                        HStack {
                            TypingIndicatorView()
                            Spacer()
                        }
                        .padding(.horizontal, 20)
                    }
                }
                .padding(.vertical, 20)
            }
            .onChange(of: ollamaService.chatHistory.count) { _, _ in
                if let lastMessage = ollamaService.chatHistory.last {
                    withAnimation {
                        proxy.scrollTo(lastMessage.id, anchor: .bottom)
                    }
                }
            }
        }
    }
    
    // MARK: - Welcome View
    private var welcomeView: some View {
        VStack(spacing: 20) {
            Image(systemName: "text.book.closed.fill")
                .font(.system(size: 50))
                .foregroundStyle(
                    LinearGradient(
                        colors: [AppColors.purpleAccent, AppColors.tealAccent],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            Text("Manuscript AI Assistant")
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(AppColors.primaryText)
            
            Text("Ask me anything about manuscripts, transcription, dating, or paleography.")
                .font(.system(size: 15))
                .foregroundColor(AppColors.secondaryText)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            // Quick prompts
            VStack(spacing: 12) {
                quickPromptButton("Help me transcribe Latin text")
                quickPromptButton("What features indicate 15th century script?")
                quickPromptButton("Explain TEI MS encoding standards")
            }
            .padding(.top, 10)
        }
        .padding(.vertical, 40)
    }
    
    private func quickPromptButton(_ text: String) -> some View {
        Button(action: {
            messageText = text
            sendMessage()
        }) {
            HStack {
                Text(text)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(AppColors.primaryText)
                Spacer()
                Image(systemName: "arrow.right.circle.fill")
                    .foregroundColor(AppColors.purpleAccent)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.gray.opacity(0.08))
            .cornerRadius(12)
        }
        .padding(.horizontal, 30)
    }
    
    // MARK: - Input Area
    private var inputAreaView: some View {
        HStack(spacing: 12) {
            // Text field
            HStack {
                TextField("Ask about manuscripts...", text: $messageText, axis: .vertical)
                    .font(.system(size: 15))
                    .lineLimit(1...4)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
            }
            .background(Color.gray.opacity(0.08))
            .cornerRadius(24)
            
            // Send button
            Button(action: sendMessage) {
                Image(systemName: "paperplane.fill")
                    .font(.system(size: 18))
                    .foregroundColor(.white)
                    .frame(width: 48, height: 48)
                    .background(
                        LinearGradient(
                            colors: messageText.isEmpty || ollamaService.isLoading
                                ? [Color.gray, Color.gray]
                                : [AppColors.purpleAccent, AppColors.tealAccent],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(Circle())
            }
            .disabled(messageText.isEmpty || ollamaService.isLoading)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(AppColors.cardBackground)
        .overlay(
            Rectangle()
                .fill(Color.gray.opacity(0.15))
                .frame(height: 1),
            alignment: .top
        )
    }
    
    // MARK: - Send Message
    private func sendMessage() {
        guard !messageText.isEmpty else { return }
        
        let message = messageText
        messageText = ""
        
        Task {
            do {
                _ = try await ollamaService.sendMessage(message, context: manuscriptContext)
            } catch {
                errorMessage = error.localizedDescription
                showError = true
            }
        }
    }
}

// MARK: - Message Bubble View
struct MessageBubbleView: View {
    let message: ChatMessage
    
    var isUser: Bool {
        message.role == "user"
    }
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            if isUser { Spacer(minLength: 60) }
            
            if !isUser {
                // AI Avatar
                Image(systemName: "sparkles")
                    .font(.system(size: 14))
                    .foregroundColor(.white)
                    .frame(width: 32, height: 32)
                    .background(
                        LinearGradient(
                            colors: [AppColors.purpleAccent, AppColors.tealAccent],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(Circle())
            }
            
            VStack(alignment: isUser ? .trailing : .leading, spacing: 4) {
                Text(message.content)
                    .font(.system(size: 15))
                    .foregroundColor(isUser ? .white : AppColors.primaryText)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(
                        isUser
                            ? AnyShapeStyle(LinearGradient(
                                colors: [AppColors.purpleAccent, AppColors.tealAccent],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ))
                            : AnyShapeStyle(Color.gray.opacity(0.1))
                    )
                    .cornerRadius(20, corners: isUser ? [.topLeft, .topRight, .bottomLeft] : [.topLeft, .topRight, .bottomRight])
                
                Text(message.timestamp, style: .time)
                    .font(.system(size: 11))
                    .foregroundColor(AppColors.secondaryText)
            }
            
            if isUser {
                // User Avatar
                Image(systemName: "person.fill")
                    .font(.system(size: 14))
                    .foregroundColor(.white)
                    .frame(width: 32, height: 32)
                    .background(AppColors.purpleAccent.opacity(0.7))
                    .clipShape(Circle())
            }
            
            if !isUser { Spacer(minLength: 60) }
        }
        .padding(.horizontal, 20)
    }
}

// MARK: - Typing Indicator
struct TypingIndicatorView: View {
    @State private var animationOffset: CGFloat = 0
    
    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<3, id: \.self) { index in
                Circle()
                    .fill(AppColors.purpleAccent)
                    .frame(width: 8, height: 8)
                    .offset(y: animationOffset)
                    .animation(
                        Animation.easeInOut(duration: 0.4)
                            .repeatForever(autoreverses: true)
                            .delay(Double(index) * 0.15),
                        value: animationOffset
                    )
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(Color.gray.opacity(0.1))
        .cornerRadius(20)
        .onAppear {
            animationOffset = -5
        }
    }
}

// MARK: - Corner Radius Extension
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

#Preview {
    AIChatView()
}
