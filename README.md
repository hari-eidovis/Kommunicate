# Kommunicate iOS Assignment

SwiftUI demo app that integrates the Kommunicate iOS SDK and exposes the three required chat actions on a single screen:

- `Open Chat List`
- `Chat with Specific User`
- `Start New Chat`

## What is implemented

- Kommunicate setup in the app and launched from a basic SwiftUI screen.
- SDK setup in [`Kommunicate/AppDelegate.swift`](/Users/hariom/Desktop/Kommunicate/Kommunicate/AppDelegate.swift).
- Random demo user registration before any chat action.
- Fixed user flow for `user123`. The SDK reopens the same thread by `clientConversationId`, so `user123` is used as the stable key for that chat.
- New chat creation using the default `KMConversationBuilder` configuration.
- Extra SDK list UI actions like FAQ and built-in start-chat buttons are hidden so the assignment is driven by the three app buttons.

## Main files

- [`Kommunicate/ContentView.swift`](/Users/hariom/Desktop/Kommunicate/Kommunicate/ContentView.swift)
- [`Kommunicate/AppDelegate.swift`](/Users/hariom/Desktop/Kommunicate/Kommunicate/AppDelegate.swift)
- [`Kommunicate/KommunicateConfiguration.swift`](/Users/hariom/Desktop/Kommunicate/Kommunicate/KommunicateConfiguration.swift)

## SDK references used

- Installation: https://docs.kommunicate.io/docs/ios-installation
- SwiftUI setup: https://docs.kommunicate.io/docs/ios-swiftui-setup
- Authentication: https://docs.kommunicate.io/docs/ios-authentication
- Conversation: https://docs.kommunicate.io/docs/ios-conversation
- Customization: https://docs.kommunicate.io/docs/ios-customization

## Test flow

1. Launch the app.
2. Tap `Open Chat List` to open the conversation list.
3. Tap `Chat with Specific User` to open the fixed `user123` chat. If it already exists, Kommunicate reopens it.
4. Tap `Start New Chat` to launch a brand-new chat.

## Dashboard work required for final submission

The code is complete, but these two deliverables still need to be done manually in the Kommunicate dashboard because they require your account/session:

1. Create or confirm the Kommunicate account and App ID.
2. Create a Kompose bot, add the welcome message, and train the pricing page URL:
   `https://www.kommunicate.io/pricing/`

## Remaining submission items

- Push this project to GitHub or upload it to Google Drive.
- Record a short screen capture showing the three buttons working on device/simulator.
