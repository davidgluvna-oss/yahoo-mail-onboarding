import SwiftUI

// MARK: - Celebration Screen — Confetti + "Your inbox is ready!"

struct CelebrationView: View {
    @EnvironmentObject var state: OnboardingState

    @State private var showContent = false
    @State private var showConfetti = false
    @State private var checkmarkScale: CGFloat = 0
    @State private var titleOffset: CGFloat = 30
    @State private var buttonOpacity: Double = 0

    var body: some View {
        ZStack {
            // Background
            DesignTokens.backgroundPrimary.ignoresSafeArea()

            // Content
            VStack(spacing: 0) {
                Spacer()

                // Success badge
                ZStack {
                    // Outer ring pulse
                    Circle()
                        .stroke(DesignTokens.success.opacity(0.15), lineWidth: 3)
                        .frame(width: 140, height: 140)
                        .scaleEffect(showContent ? 1.2 : 0.8)
                        .opacity(showContent ? 0 : 1)
                        .animation(
                            .easeOut(duration: 1.5).repeatForever(autoreverses: false),
                            value: showContent
                        )

                    // Inner circle
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [DesignTokens.success, Color(hex: 0x15803D)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 100, height: 100)
                        .shadow(color: DesignTokens.success.opacity(0.3), radius: 20, y: 8)
                        .scaleEffect(checkmarkScale)

                    Image(systemName: "checkmark")
                        .font(.system(size: 44, weight: .bold))
                        .foregroundColor(.white)
                        .scaleEffect(checkmarkScale)
                }

                Spacer()
                    .frame(height: DesignTokens.Spacing.xxl)

                // Title
                VStack(spacing: DesignTokens.Spacing.sm) {
                    Text("Your inbox is ready!")
                        .titleBrandStyle(size: 32)
                        .offset(y: titleOffset)
                        .opacity(showContent ? 1 : 0)

                    Text("We've set up everything based on your preferences.\nTime to experience email, reimagined.")
                        .bodyStyle(color: DesignTokens.foregroundSecondary)
                        .multilineTextAlignment(.center)
                        .lineSpacing(2)
                        .padding(.horizontal, DesignTokens.Spacing.xl)
                        .offset(y: titleOffset)
                        .opacity(showContent ? 1 : 0)
                }

                Spacer()
                    .frame(height: DesignTokens.Spacing.xl)

                // Stats summary
                if showContent {
                    StatsRow(state: state)
                        .padding(.horizontal, DesignTokens.Spacing.lg)
                        .transition(.opacity.combined(with: .move(edge: .bottom)))
                }

                Spacer()

                // CTA
                GameButton(title: "Open Your Inbox", icon: "envelope.open.fill") {
                    HapticManager.shared.success()
                    state.navigateTo(.inbox)
                }
                .padding(.horizontal, DesignTokens.Spacing.lg)
                .padding(.bottom, DesignTokens.Spacing.xl)
                .opacity(buttonOpacity)
            }

            // Confetti overlay
            if showConfetti {
                ConfettiView()
                    .ignoresSafeArea()
            }
        }
        .onAppear {
            animateEntrance()
        }
    }

    private func animateEntrance() {
        // Checkmark bounces in
        withAnimation(DesignTokens.Animation.springBouncy.delay(0.2)) {
            checkmarkScale = 1.0
        }

        // Text slides up
        withAnimation(DesignTokens.Animation.springSmooth.delay(0.5)) {
            showContent = true
            titleOffset = 0
        }

        // Confetti burst
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            showConfetti = true
            HapticManager.shared.success()
        }

        // Button fades in
        withAnimation(.easeOut(duration: 0.4).delay(1.0)) {
            buttonOpacity = 1.0
        }
    }
}

// MARK: - Stats Summary Row

private struct StatsRow: View {
    let state: OnboardingState

    var body: some View {
        HStack(spacing: 0) {
            StatItem(
                value: "\(state.selectedCategories.count)",
                label: "Categories",
                emoji: "📂"
            )

            Divider()
                .frame(height: 40)

            StatItem(
                value: state.streakTime?.label ?? "—",
                label: "Check-in",
                emoji: "🔥"
            )

            Divider()
                .frame(height: 40)

            StatItem(
                value: "\(state.connectedAccounts.count)",
                label: "Accounts",
                emoji: "🔗"
            )
        }
        .padding(.vertical, DesignTokens.Spacing.md)
        .background(
            RoundedRectangle(cornerRadius: DesignTokens.Radius.lg)
                .fill(DesignTokens.backgroundTint)
        )
    }
}

private struct StatItem: View {
    let value: String
    let label: String
    let emoji: String

    var body: some View {
        VStack(spacing: DesignTokens.Spacing.xxs) {
            Text(emoji)
                .font(.system(size: 20))
            Text(value)
                .font(Typography.semibold(size: 16))
                .foregroundColor(DesignTokens.foregroundPrimary)
            Text(label)
                .font(Typography.caption(size: 11))
                .foregroundColor(DesignTokens.foregroundSecondary)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    CelebrationView()
        .environmentObject(OnboardingState())
}
