import SwiftUI

// MARK: - Hook Screen — Feature highlights + CTA

struct HookView: View {
    @EnvironmentObject var state: OnboardingState

    @State private var logoScale: CGFloat = 0.5
    @State private var logoOpacity: Double = 0
    @State private var featuresOpacity: Double = 0
    @State private var ctaOpacity: Double = 0
    @State private var currentFeature: Int = 0

    private let features: [(emoji: String, title: String, subtitle: String)] = [
        ("🧠", "AI-Powered Sorting", "Your inbox learns what matters to you"),
        ("🔥", "Daily Streaks", "Build a habit of inbox zero"),
        ("📦", "Package Tracking", "See delivery updates right in your mail"),
        ("🎯", "Smart Categories", "Personal, Finance, Shopping — auto-sorted"),
    ]

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            // Logo + brand
            VStack(spacing: DesignTokens.Spacing.md) {
                // Yahoo Mail icon
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [DesignTokens.brandPrimary, DesignTokens.brandDark],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 88, height: 88)

                    Text("Y!")
                        .font(.system(size: 36, weight: .black))
                        .foregroundColor(.white)
                }
                .scaleEffect(logoScale)
                .opacity(logoOpacity)

                VStack(spacing: DesignTokens.Spacing.xs) {
                    Text("Yahoo Mail")
                        .titleBrandStyle(size: 36)

                    Text("Your inbox, reimagined")
                        .bodyStyle(color: DesignTokens.foregroundSecondary)
                }
                .opacity(logoOpacity)
            }

            Spacer()
                .frame(height: DesignTokens.Spacing.xxl)

            // Feature carousel
            VStack(spacing: DesignTokens.Spacing.md) {
                ForEach(Array(features.enumerated()), id: \.offset) { index, feature in
                    HStack(spacing: DesignTokens.Spacing.md) {
                        Text(feature.emoji)
                            .font(.system(size: 32))
                            .frame(width: 48)

                        VStack(alignment: .leading, spacing: 2) {
                            Text(feature.title)
                                .font(Typography.semibold(size: 15))
                                .foregroundColor(DesignTokens.foregroundPrimary)

                            Text(feature.subtitle)
                                .font(Typography.caption())
                                .foregroundColor(DesignTokens.foregroundSecondary)
                        }

                        Spacer()
                    }
                    .padding(DesignTokens.Spacing.md)
                    .background(
                        RoundedRectangle(cornerRadius: DesignTokens.Radius.md)
                            .fill(DesignTokens.backgroundTint)
                    )
                    .opacity(featuresOpacity)
                    .offset(y: featuresOpacity == 0 ? 20 : 0)
                    .animation(
                        DesignTokens.Animation.springSmooth.delay(0.4 + Double(index) * 0.1),
                        value: featuresOpacity
                    )
                }
            }
            .padding(.horizontal, DesignTokens.Spacing.lg)

            Spacer()

            // CTA
            VStack(spacing: DesignTokens.Spacing.md) {
                GameButton(title: "Get Started", icon: "arrow.right") {
                    state.navigateTo(.categories)
                }

                TextButton(title: "I already have an account") {
                    // Deep link to sign-in flow
                    state.navigateTo(.byoi)
                }
            }
            .padding(.horizontal, DesignTokens.Spacing.lg)
            .padding(.bottom, DesignTokens.Spacing.xl)
            .opacity(ctaOpacity)
        }
        .background(DesignTokens.backgroundPrimary.ignoresSafeArea())
        .onAppear {
            withAnimation(DesignTokens.Animation.springBouncy.delay(0.2)) {
                logoScale = 1.0
                logoOpacity = 1.0
            }
            withAnimation(.easeOut(duration: 0.5).delay(0.4)) {
                featuresOpacity = 1.0
            }
            withAnimation(.easeOut(duration: 0.4).delay(0.8)) {
                ctaOpacity = 1.0
            }
        }
    }
}

#Preview {
    HookView()
        .environmentObject(OnboardingState())
}
