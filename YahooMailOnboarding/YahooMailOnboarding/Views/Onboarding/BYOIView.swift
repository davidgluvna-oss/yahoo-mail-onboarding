import SwiftUI

// MARK: - Bring Your Own Inbox — Connect accounts

struct BYOIView: View {
    @EnvironmentObject var state: OnboardingState

    @State private var headerOpacity: Double = 0
    @State private var cardsOpacity: Double = 0
    @State private var isConnectingGmail = false
    @State private var isConnectingOutlook = false
    @State private var gmailConnected = false
    @State private var outlookConnected = false

    var body: some View {
        VStack(spacing: 0) {
            Spacer()
                .frame(height: DesignTokens.Spacing.xxl)

            // Header
            VStack(spacing: DesignTokens.Spacing.md) {
                ZStack {
                    Circle()
                        .fill(DesignTokens.backgroundTint)
                        .frame(width: 80, height: 80)

                    Image(systemName: "tray.2.fill")
                        .font(.system(size: 36))
                        .foregroundColor(DesignTokens.brandPrimary)
                }

                VStack(spacing: DesignTokens.Spacing.xs) {
                    Text("Bring your inbox")
                        .titleStyle(size: 26)

                    Text("Connect your other accounts to see\nall your email in one place.")
                        .bodyStyle(color: DesignTokens.foregroundSecondary)
                        .multilineTextAlignment(.center)
                        .lineSpacing(2)
                }
            }
            .opacity(headerOpacity)

            Spacer()
                .frame(height: DesignTokens.Spacing.xxl)

            // Account connection cards
            VStack(spacing: DesignTokens.Spacing.md) {
                // Gmail
                AccountConnectCard(
                    provider: "Gmail",
                    icon: "envelope.fill",
                    color: Color(hex: 0xEA4335),
                    secondaryColor: Color(hex: 0xFEE2E2),
                    isConnecting: isConnectingGmail,
                    isConnected: gmailConnected
                ) {
                    simulateConnection(provider: .gmail)
                }
                .opacity(cardsOpacity)
                .offset(y: cardsOpacity == 0 ? 16 : 0)
                .animation(
                    DesignTokens.Animation.springSmooth.delay(0.2),
                    value: cardsOpacity
                )

                // Outlook
                AccountConnectCard(
                    provider: "Outlook",
                    icon: "envelope.badge.fill",
                    color: Color(hex: 0x0078D4),
                    secondaryColor: Color(hex: 0xDBEAFE),
                    isConnecting: isConnectingOutlook,
                    isConnected: outlookConnected
                ) {
                    simulateConnection(provider: .outlook)
                }
                .opacity(cardsOpacity)
                .offset(y: cardsOpacity == 0 ? 16 : 0)
                .animation(
                    DesignTokens.Animation.springSmooth.delay(0.3),
                    value: cardsOpacity
                )
            }
            .padding(.horizontal, DesignTokens.Spacing.lg)

            // Connected count
            if !state.connectedAccounts.isEmpty {
                HStack(spacing: DesignTokens.Spacing.xxs) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(DesignTokens.success)
                    Text("\(state.connectedAccounts.count) account\(state.connectedAccounts.count == 1 ? "" : "s") connected")
                        .font(Typography.semibold(size: 14))
                        .foregroundColor(DesignTokens.success)
                }
                .padding(.top, DesignTokens.Spacing.md)
                .transition(.scale.combined(with: .opacity))
            }

            Spacer()

            // CTA
            VStack(spacing: DesignTokens.Spacing.sm) {
                GameButton(
                    title: state.connectedAccounts.isEmpty ? "Continue without connecting" : "Continue",
                    icon: "arrow.right",
                    style: state.connectedAccounts.isEmpty ? .secondary : .primary
                ) {
                    state.navigateTo(.building)
                }

                if state.connectedAccounts.isEmpty {
                    Text("You can always connect accounts later")
                        .captionStyle()
                }
            }
            .padding(.horizontal, DesignTokens.Spacing.lg)
            .padding(.bottom, DesignTokens.Spacing.lg)
        }
        .background(DesignTokens.backgroundPrimary.ignoresSafeArea())
        .onAppear {
            withAnimation(.easeOut(duration: 0.5).delay(0.1)) {
                headerOpacity = 1.0
            }
            withAnimation(.easeOut(duration: 0.5).delay(0.2)) {
                cardsOpacity = 1.0
            }
        }
    }

    // MARK: - Simulate OAuth Connection

    private func simulateConnection(provider: ConnectedAccount.AccountProvider) {
        switch provider {
        case .gmail:
            guard !gmailConnected else { return }
            isConnectingGmail = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation(DesignTokens.Animation.springSmooth) {
                    isConnectingGmail = false
                    gmailConnected = true
                    state.connectAccount(ConnectedAccount(
                        id: UUID().uuidString,
                        provider: .gmail,
                        email: "user@gmail.com",
                        displayName: "Personal Gmail"
                    ))
                }
            }
        case .outlook:
            guard !outlookConnected else { return }
            isConnectingOutlook = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation(DesignTokens.Animation.springSmooth) {
                    isConnectingOutlook = false
                    outlookConnected = true
                    state.connectAccount(ConnectedAccount(
                        id: UUID().uuidString,
                        provider: .outlook,
                        email: "user@outlook.com",
                        displayName: "Work Outlook"
                    ))
                }
            }
        }
    }
}

// MARK: - Account Connect Card

private struct AccountConnectCard: View {
    let provider: String
    let icon: String
    let color: Color
    let secondaryColor: Color
    let isConnecting: Bool
    let isConnected: Bool
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: {
            guard !isConnected && !isConnecting else { return }
            HapticManager.shared.mediumTap()
            action()
        }) {
            HStack(spacing: DesignTokens.Spacing.md) {
                // Provider icon
                ZStack {
                    RoundedRectangle(cornerRadius: DesignTokens.Radius.sm)
                        .fill(secondaryColor)
                        .frame(width: 48, height: 48)

                    Image(systemName: icon)
                        .font(.system(size: 22))
                        .foregroundColor(color)
                }

                // Text
                VStack(alignment: .leading, spacing: 2) {
                    Text("Connect \(provider)")
                        .font(Typography.semibold(size: 16))
                        .foregroundColor(DesignTokens.foregroundPrimary)

                    Text(isConnected ? "Connected" : "Import your emails")
                        .font(Typography.caption())
                        .foregroundColor(isConnected ? DesignTokens.success : DesignTokens.foregroundSecondary)
                }

                Spacer()

                // Status
                if isConnecting {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: color))
                } else if isConnected {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 24))
                        .foregroundColor(DesignTokens.success)
                        .transition(.scale.combined(with: .opacity))
                } else {
                    Image(systemName: "arrow.right.circle")
                        .font(.system(size: 24))
                        .foregroundColor(DesignTokens.foregroundTertiary)
                }
            }
            .padding(DesignTokens.Spacing.md)
            .background(
                RoundedRectangle(cornerRadius: DesignTokens.Radius.lg)
                    .fill(isConnected ? DesignTokens.success.opacity(0.05) : DesignTokens.backgroundPrimary)
            )
            .overlay(
                RoundedRectangle(cornerRadius: DesignTokens.Radius.lg)
                    .strokeBorder(
                        isConnected ? DesignTokens.success.opacity(0.3) : DesignTokens.border,
                        lineWidth: 1
                    )
            )
            .scaleEffect(isPressed ? 0.98 : 1.0)
        }
        .buttonStyle(PlainButtonStyle())
        .disabled(isConnected || isConnecting)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    withAnimation(.easeInOut(duration: 0.1)) { isPressed = true }
                }
                .onEnded { _ in
                    withAnimation(DesignTokens.Animation.springQuick) { isPressed = false }
                }
        )
    }
}

#Preview {
    BYOIView()
        .environmentObject(OnboardingState())
}
