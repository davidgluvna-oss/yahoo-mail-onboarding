import SwiftUI

// MARK: - Transition Screen (between onboarding steps)

struct TransitionView: View {
    let emoji: String
    let message: String
    var submessage: String? = nil

    @State private var emojiScale: CGFloat = 0.3
    @State private var emojiOpacity: Double = 0
    @State private var textOpacity: Double = 0
    @State private var dotsPhase: Int = 0

    var body: some View {
        ZStack {
            // Purple gradient background
            LinearGradient(
                colors: [
                    DesignTokens.brandPrimary,
                    DesignTokens.brandDark
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: DesignTokens.Spacing.lg) {
                // Animated emoji
                Text(emoji)
                    .font(.system(size: 80))
                    .scaleEffect(emojiScale)
                    .opacity(emojiOpacity)

                // Message
                VStack(spacing: DesignTokens.Spacing.xs) {
                    Text(message)
                        .font(Typography.title(size: 24))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)

                    if let sub = submessage {
                        Text(sub)
                            .font(Typography.body())
                            .foregroundColor(.white.opacity(0.7))
                            .multilineTextAlignment(.center)
                    }
                }
                .opacity(textOpacity)

                // Loading dots
                HStack(spacing: 6) {
                    ForEach(0..<3, id: \.self) { index in
                        Circle()
                            .fill(.white.opacity(dotsPhase > index ? 1.0 : 0.3))
                            .frame(width: 8, height: 8)
                            .scaleEffect(dotsPhase > index ? 1.2 : 1.0)
                    }
                }
                .opacity(textOpacity)
                .padding(.top, DesignTokens.Spacing.md)
            }
            .padding(DesignTokens.Spacing.xl)
        }
        .onAppear {
            withAnimation(DesignTokens.Animation.springBouncy.delay(0.1)) {
                emojiScale = 1.0
                emojiOpacity = 1.0
            }
            withAnimation(.easeOut(duration: 0.4).delay(0.3)) {
                textOpacity = 1.0
            }
            startDotsAnimation()
        }
    }

    private func startDotsAnimation() {
        Timer.scheduledTimer(withTimeInterval: 0.4, repeats: true) { timer in
            withAnimation(.easeInOut(duration: 0.2)) {
                dotsPhase = (dotsPhase + 1) % 4
            }
        }
    }
}

#Preview {
    TransitionView(
        emoji: "✨",
        message: "Setting up your inbox",
        submessage: "This will only take a moment"
    )
}
