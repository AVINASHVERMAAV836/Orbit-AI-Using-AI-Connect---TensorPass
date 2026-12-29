# Orbit AI for iOS

Native SwiftUI chat screen for iPhone. It includes a welcome state, suggested prompts, a message composer, and chat bubbles.

## Open in Xcode

Create a new iOS App project named `OrbitAI` in Xcode, choose SwiftUI, then replace its generated `OrbitAIApp.swift` and `ContentView.swift` with the files in this folder and add `ChatMessage.swift` to the app target. Set the deployment target to iOS 17 or later.

The current screen is a UI starter: sending a message adds the visitor's bubble, but no model response is wired yet. AI Connect's documented integration is a web SDK and Web Component; it does not provide a native SwiftUI client in the supplied project documentation. For an iOS app, choose a native model/API integration or host the AI Connect experience as a website opened in a supported browser.
