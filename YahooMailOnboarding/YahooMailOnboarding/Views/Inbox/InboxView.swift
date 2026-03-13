import SwiftUI

// MARK: - Inbox View — Full Orbit design

struct InboxView: View {
    @EnvironmentObject var state: OnboardingState

    @State private var selectedTab: InboxTab = .all
    @State private var headerOpacity: Double = 0
    @State private var listOpacity: Double = 0
    @State private var fabOpacity: Double = 0

    private var filteredEmails: [EmailItem] {
        switch selectedTab {
        case .all:
            return EmailItem.sampleEmails
        case .primary:
            return EmailItem.sampleEmails.filter { $0.tab == .primary }
        case .offers:
            return EmailItem.sampleEmails.filter { $0.tab == .offers }
        case .other:
            return EmailItem.sampleEmails.filter { $0.tab == .other }
        }
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            VStack(spacing: 0) {
                // Header
                InboxHeader()
                    .opacity(headerOpacity)

                // Tab bar
                InboxTabBar(selectedTab: $selectedTab)
                    .opacity(headerOpacity)

                Divider()
                    .foregroundColor(DesignTokens.border)

                // Email list
                ScrollView(showsIndicators: false) {
                    LazyVStack(spacing: 0) {
                        // Streak banner
                        StreakBanner()
                            .padding(.horizontal, DesignTokens.Spacing.md)
                            .padding(.vertical, DesignTokens.Spacing.sm)

                        // Emails
                        ForEach(filteredEmails) { email in
                            EmailRowView(email: email)

                            Divider()
                                .padding(.leading, 68)
                        }
                    }
                    .padding(.bottom, 120) // Space for FAB
                }
                .opacity(listOpacity)
            }

            // Floating action bar
            FloatingActionBar()
                .opacity(fabOpacity)
        }
        .background(DesignTokens.backgroundPrimary.ignoresSafeArea())
        .onAppear {
            withAnimation(.easeOut(duration: 0.4).delay(0.1)) {
                headerOpacity = 1.0
            }
            withAnimation(.easeOut(duration: 0.5).delay(0.25)) {
                listOpacity = 1.0
            }
            withAnimation(.easeOut(duration: 0.4).delay(0.5)) {
                fabOpacity = 1.0
            }
        }
    }
}

// MARK: - Inbox Header

private struct InboxHeader: View {
    var body: some View {
        HStack(alignment: .center) {
            // Avatar
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [DesignTokens.brandPrimary, DesignTokens.brandDark],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 36, height: 36)

                Text("Y")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
            }

            // Title (serif Orbit style)
            Text("Inbox")
                .titleBrandStyle(size: 28)

            // Y+ badge
            Text("Y+")
                .font(Typography.semibold(size: 11))
                .foregroundColor(DesignTokens.brandPrimary)
                .padding(.horizontal, 6)
                .padding(.vertical, 2)
                .background(
                    Capsule()
                        .fill(DesignTokens.brandPrimary.opacity(0.12))
                )

            Spacer()

            // Notification bell
            Button(action: {
                HapticManager.shared.lightTap()
            }) {
                ZStack(alignment: .topTrailing) {
                    Image(systemName: "bell")
                        .font(.system(size: 20))
                        .foregroundColor(DesignTokens.foregroundPrimary)

                    // Notification badge
                    Circle()
                        .fill(DesignTokens.brandPrimary)
                        .frame(width: 8, height: 8)
                        .offset(x: 2, y: -2)
                }
            }
        }
        .padding(.horizontal, DesignTokens.Spacing.md)
        .padding(.vertical, DesignTokens.Spacing.sm)
    }
}

// MARK: - Streak Banner

private struct StreakBanner: View {
    @State private var flameScale: CGFloat = 1.0

    var body: some View {
        HStack(spacing: DesignTokens.Spacing.sm) {
            Text("🔥")
                .font(.system(size: 24))
                .scaleEffect(flameScale)
                .onAppear {
                    withAnimation(
                        .easeInOut(duration: 0.6)
                        .repeatForever(autoreverses: true)
                    ) {
                        flameScale = 1.15
                    }
                }

            VStack(alignment: .leading, spacing: 1) {
                Text("1 day streak!")
                    .font(Typography.semibold(size: 14))
                    .foregroundColor(DesignTokens.streakOrange)

                Text("Check in tomorrow to keep it going")
                    .font(Typography.caption(size: 12))
                    .foregroundColor(DesignTokens.foregroundSecondary)
            }

            Spacer()

            // Streak counter
            Text("1")
                .font(Typography.title(size: 20))
                .foregroundColor(DesignTokens.streakOrange)
                .frame(width: 36, height: 36)
                .background(
                    Circle()
                        .fill(DesignTokens.streakOrange.opacity(0.12))
                )
        }
        .padding(DesignTokens.Spacing.sm)
        .background(
            RoundedRectangle(cornerRadius: DesignTokens.Radius.md)
                .fill(DesignTokens.streakOrange.opacity(0.06))
                .overlay(
                    RoundedRectangle(cornerRadius: DesignTokens.Radius.md)
                        .strokeBorder(DesignTokens.streakOrange.opacity(0.15), lineWidth: 1)
                )
        )
    }
}

#Preview {
    InboxView()
        .environmentObject(OnboardingState())
}
