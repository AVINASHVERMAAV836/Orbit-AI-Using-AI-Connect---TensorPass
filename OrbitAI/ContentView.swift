import SwiftUI

private enum OrbitStyle {
    static let ink = Color(red: 0.13, green: 0.14, blue: 0.22)
    static let muted = Color(red: 0.55, green: 0.57, blue: 0.65)
    static let purple = Color(red: 0.45, green: 0.40, blue: 0.91)
    static let canvas = Color(red: 0.97, green: 0.97, blue: 0.99)
    static let line = Color(red: 0.91, green: 0.92, blue: 0.95)
}

struct ContentView: View {
    @State private var draft = ""
    @State private var messages: [ChatMessage] = [
        ChatMessage(
            role: .assistant,
            text: "Hi Avinash! Tell me what you’re thinking about and we’ll work through it together.",
            time: .now
        )
    ]
    @FocusState private var composerIsFocused: Bool

    private let prompts = [
        Prompt(title: "Make a plan", detail: "Break a big goal into steps", symbol: "arrow.up.right", tint: Color(red: 0.98, green: 0.91, blue: 0.88)),
        Prompt(title: "Learn something", detail: "Make a tricky idea click", symbol: "sparkle", tint: Color(red: 0.93, green: 0.92, blue: 1.0)),
        Prompt(title: "Get creative", detail: "Find a fresh perspective", symbol: "circle.lefthalf.filled", tint: Color(red: 0.89, green: 0.96, blue: 0.92)),
        Prompt(title: "Write together", detail: "Shape the words you need", symbol: "pencil.line", tint: Color(red: 1.0, green: 0.96, blue: 0.87))
    ]

    var body: some View {
        VStack(spacing: 0) {
            navigationBar

            ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        welcome
                        assistantCard
                        messageList
                            .id("messages-bottom")
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 24)
                    .padding(.bottom, 22)
                }
                .scrollIndicators(.hidden)
                .onChange(of: messages.count) { _, _ in
                    withAnimation(.easeOut(duration: 0.25)) {
                        proxy.scrollTo("messages-bottom", anchor: .bottom)
                    }
                }
            }

            composer
        }
        .background(OrbitStyle.canvas.ignoresSafeArea())
        .preferredColorScheme(.light)
    }

    private var navigationBar: some View {
        HStack(spacing: 12) {
            OrbitMark(size: 37)
            VStack(alignment: .leading, spacing: 3) {
                Text("Orbit assistant")
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundStyle(OrbitStyle.ink)
                HStack(spacing: 5) {
                    Circle().fill(Color(red: 0.34, green: 0.76, blue: 0.60)).frame(width: 6, height: 6)
                    Text("Ready to help")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(OrbitStyle.muted)
                }
            }
            Spacer()
            Button {
                messages = [ChatMessage(role: .assistant, text: "Hi Avinash! Tell me what you’re thinking about and we’ll work through it together.", time: .now)]
            } label: {
                Image(systemName: "square.and.pencil")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(OrbitStyle.purple)
                    .frame(width: 40, height: 40)
                    .background(.white, in: RoundedRectangle(cornerRadius: 13))
                    .overlay(RoundedRectangle(cornerRadius: 13).stroke(OrbitStyle.line, lineWidth: 1))
            }
            .accessibilityLabel("Start a new chat")
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(.white)
        .overlay(alignment: .bottom) { OrbitStyle.line.frame(height: 1) }
    }

    private var welcome: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 6) {
                Image(systemName: "sparkle")
                Text("YOUR AI, YOUR WAY")
                    .tracking(1.1)
            }
            .font(.system(size: 10, weight: .bold))
            .foregroundStyle(OrbitStyle.purple)

            (Text("Good ideas start\nwith a ") + Text("conversation.").foregroundColor(OrbitStyle.purple))
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .tracking(-1.4)
                .lineSpacing(1)
                .foregroundStyle(OrbitStyle.ink)
                .fixedSize(horizontal: false, vertical: true)

            Text("Think out loud, get unstuck, or explore something new. Your assistant is ready when you are.")
                .font(.system(size: 13))
                .lineSpacing(4)
                .foregroundStyle(OrbitStyle.muted)
        }
        .padding(.top, 2)
    }

    private var assistantCard: some View {
        VStack(alignment: .leading, spacing: 17) {
            HStack(spacing: 10) {
                OrbitMark(size: 34)
                VStack(alignment: .leading, spacing: 3) {
                    Text("A little inspiration")
                        .font(.system(size: 14, weight: .semibold, design: .rounded))
                        .foregroundStyle(OrbitStyle.ink)
                    Text("Choose a starting point, or ask your own question.")
                        .font(.system(size: 11))
                        .foregroundStyle(OrbitStyle.muted)
                }
            }

            LazyVGrid(columns: [GridItem(.flexible(), spacing: 9), GridItem(.flexible(), spacing: 9)], spacing: 9) {
                ForEach(prompts) { prompt in
                    Button {
                        draft = prompt.sample
                        composerIsFocused = true
                    } label: {
                        VStack(alignment: .leading, spacing: 9) {
                            Image(systemName: prompt.symbol)
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(OrbitStyle.purple)
                                .frame(width: 29, height: 29)
                                .background(prompt.tint, in: RoundedRectangle(cornerRadius: 9))
                            Text(prompt.title)
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundStyle(OrbitStyle.ink)
                            Text(prompt.detail)
                                .font(.system(size: 9))
                                .foregroundStyle(OrbitStyle.muted)
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                        }
                        .frame(maxWidth: .infinity, minHeight: 87, alignment: .leading)
                        .padding(.horizontal, 11)
                        .padding(.vertical, 10)
                        .background(.white, in: RoundedRectangle(cornerRadius: 12))
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(OrbitStyle.line, lineWidth: 1))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(15)
        .background(.white, in: RoundedRectangle(cornerRadius: 17))
        .overlay(RoundedRectangle(cornerRadius: 17).stroke(OrbitStyle.line, lineWidth: 1))
        .shadow(color: OrbitStyle.ink.opacity(0.035), radius: 16, y: 5)
    }

    private var messageList: some View {
        VStack(spacing: 13) {
            ForEach(messages) { message in
                MessageBubble(message: message)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var composer: some View {
        HStack(alignment: .bottom, spacing: 10) {
            TextField("Message Orbit...", text: $draft, axis: .vertical)
                .lineLimit(1...5)
                .font(.system(size: 14))
                .focused($composerIsFocused)
                .submitLabel(.send)
                .onSubmit(sendMessage)
                .padding(.vertical, 12)
                .accessibilityLabel("Message Orbit")

            Button(action: sendMessage) {
                Image(systemName: "arrow.up")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 36, height: 36)
                    .background(draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? OrbitStyle.purple.opacity(0.48) : OrbitStyle.purple, in: RoundedRectangle(cornerRadius: 12))
            }
            .disabled(draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            .accessibilityLabel("Send message")
            .padding(.bottom, 5)
        }
        .padding(.leading, 15)
        .padding(.trailing, 8)
        .background(.white, in: RoundedRectangle(cornerRadius: 17))
        .overlay(RoundedRectangle(cornerRadius: 17).stroke(OrbitStyle.line, lineWidth: 1))
        .shadow(color: OrbitStyle.ink.opacity(0.05), radius: 14, y: 3)
        .padding(.horizontal, 16)
        .padding(.top, 9)
        .padding(.bottom, 8)
        .background(OrbitStyle.canvas)
        .overlay(alignment: .top) { OrbitStyle.line.opacity(0.6).frame(height: 1) }
    }

    private func sendMessage() {
        let text = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }
        messages.append(ChatMessage(role: .user, text: text, time: .now))
        draft = ""
        composerIsFocused = false
    }
}

private struct MessageBubble: View {
    let message: ChatMessage

    private var isUser: Bool { message.role == .user }

    var body: some View {
        HStack(alignment: .bottom, spacing: 8) {
            if isUser { Spacer(minLength: 42) }
            if !isUser { OrbitMark(size: 25) }
            Text(message.text)
                .font(.system(size: 13))
                .lineSpacing(3)
                .foregroundStyle(isUser ? .white : OrbitStyle.ink)
                .padding(.horizontal, 13)
                .padding(.vertical, 11)
                .background(isUser ? OrbitStyle.purple : .white, in: RoundedRectangle(cornerRadius: 14))
                .overlay {
                    if !isUser { RoundedRectangle(cornerRadius: 14).stroke(OrbitStyle.line, lineWidth: 1) }
                }
            if !isUser { Spacer(minLength: 28) }
        }
        .frame(maxWidth: .infinity, alignment: isUser ? .trailing : .leading)
    }
}

private struct OrbitMark: View {
    var size: CGFloat

    var body: some View {
        HStack(spacing: 2) {
            Capsule().fill(.white.opacity(0.78)).frame(width: size * 0.09, height: size * 0.29)
            Capsule().fill(.white).frame(width: size * 0.09, height: size * 0.45)
            Capsule().fill(.white.opacity(0.86)).frame(width: size * 0.09, height: size * 0.33)
        }
        .frame(width: size, height: size)
        .background(LinearGradient(colors: [Color(red: 0.61, green: 0.55, blue: 0.96), OrbitStyle.purple], startPoint: .topLeading, endPoint: .bottomTrailing), in: RoundedRectangle(cornerRadius: size * 0.31))
        .rotationEffect(.degrees(-5))
        .accessibilityHidden(true)
    }
}

private struct Prompt: Identifiable {
    let id = UUID()
    let title: String
    let detail: String
    let symbol: String
    let tint: Color

    var sample: String {
        switch title {
        case "Make a plan": "Help me turn a big goal into a simple plan for this week."
        case "Learn something": "Explain a tricky idea to me in a clear, simple way."
        case "Get creative": "Help me brainstorm a few fresh ideas for a project."
        default: "Help me write a friendly, clear message about an idea I have."
        }
    }
}

#Preview {
    ContentView()
}
