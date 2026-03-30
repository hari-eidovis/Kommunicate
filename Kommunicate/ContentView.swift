//
//  ContentView.swift
//  Kommunicate
//
//  Created by Hari's Mac on 30.03.2026.
//

import SwiftUI
import Kommunicate
internal import KommunicateCore_iOS_SDK

struct ContentView: View {
    @AppStorage(KommunicateConfig.demoUserDefaultsKey) private var storedUserId: String = ""
    @State private var statusMessage = "Tap a button to test the SDK."
    @State private var isLoading = false

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                Text("Kommunicate Assignment")
                    .font(.title2)
                    .fontWeight(.semibold)

                Text("Random login user: \(demoUserId)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Button("1. Open Chat List", action: openChatList)
                    .buttonStyle(.borderedProminent)
                    .disabled(isLoading)

                Button("2. Chat with \(KommunicateConfig.specificChatUserId)", action: chatWithSpecificUser)
                    .buttonStyle(.borderedProminent)
                    .disabled(isLoading)

                Button("3. Start New Chat", action: startNewChat)
                    .buttonStyle(.borderedProminent)
                    .disabled(isLoading)

                if isLoading {
                    ProgressView()
                }

                Text(statusMessage)
                    .font(.footnote)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.leading)

                Spacer()
            }
            .padding(24)
            .navigationTitle("Kommunicate")
        }
    }

    private func openChatList() {
        isLoading = true
        statusMessage = ""
        loginIfNeeded { success in
            guard success else {
                self.isLoading = false
                return
            }
            DispatchQueue.main.async {
                guard let vc = topViewController() else {
                    self.isLoading = false
                    self.statusMessage = "Unable to find a visible view controller."
                    return
                }
                Kommunicate.showConversations(from: vc)
                self.statusMessage = "Opened the conversation list."
                self.isLoading = false
            }
        }
    }

    private func chatWithSpecificUser() {
        isLoading = true
        statusMessage = ""
        loginIfNeeded { success in
            guard success else {
                self.isLoading = false
                return
            }

            // Kommunicate reopens an existing thread by clientConversationId,
            // so the assignment's fixed user id is used as a stable chat key.
            let conversation = KMConversationBuilder()
                .withClientConversationId(KommunicateConfig.specificChatUserId)
                .withConversationTitle("Chat with \(KommunicateConfig.specificChatUserId)")
                .useLastConversation(false)
                .build()

            launchConversation(
                conversation,
                successMessage: "Opened the chat for \(KommunicateConfig.specificChatUserId)."
            )
        }
    }

    private func startNewChat() {
        isLoading = true
        statusMessage = ""
        loginIfNeeded { success in
            guard success else {
                self.isLoading = false
                return
            }

            let conversation = KMConversationBuilder()
                .useLastConversation(false)
                .build()

            launchConversation(conversation, successMessage: "Started a new conversation.")
        }
    }

    private func loginIfNeeded(completion: @escaping (Bool) -> Void) {
        if Kommunicate.isLoggedIn {
            statusMessage = "Using the existing Kommunicate session."
            completion(true)
            return
        }

        let kmUser = KMUser()
        kmUser.userId = demoUserId
        kmUser.applicationId = KommunicateConfig.appId
        kmUser.displayName = "iOS Demo User"
        kmUser.email = "\(demoUserId)@example.com"

        Kommunicate.registerUser(kmUser) { response, error in
            DispatchQueue.main.async {
                if let error {
                    self.statusMessage = "Login failed: \(error.localizedDescription)"
                    completion(false)
                    return
                }

                if response?.isRegisteredSuccessfully() == true {
                    self.statusMessage = "Logged in as \(self.demoUserId)."
                    completion(true)
                } else {
                    self.statusMessage = "Kommunicate did not confirm the user registration."
                    completion(false)
                }
            }
        }
    }

    private func launchConversation(_ conversation: KMConversation, successMessage: String) {
        DispatchQueue.main.async {
            guard let vc = topViewController() else {
                self.isLoading = false
                self.statusMessage = "Unable to find a visible view controller."
                return
            }

            Kommunicate.launchConversation(conversation: conversation, viewController: vc) { result in
                DispatchQueue.main.async {
                    self.isLoading = false
                    switch result {
                    case .success:
                        self.statusMessage = successMessage
                    case .failure(let error):
                        self.statusMessage = "Conversation failed: \(error.localizedDescription)"
                    }
                }
            }
        }
    }

    private var demoUserId: String {
        if storedUserId.isEmpty {
            let generatedId = "ios_demo_\(UUID().uuidString.prefix(8))"
            storedUserId = String(generatedId)
        }
        return storedUserId
    }
}

private func topViewController() -> UIViewController? {
    guard let windowScene = UIApplication.shared.connectedScenes
        .compactMap({ $0 as? UIWindowScene })
        .first(where: { $0.activationState == .foregroundActive }),
          let rootVC = windowScene.windows.first(where: { $0.isKeyWindow })?.rootViewController
    else { return nil }

    var topVC = rootVC
    while let presented = topVC.presentedViewController {
        topVC = presented
    }
    return topVC
}

#Preview {
    ContentView()
}
