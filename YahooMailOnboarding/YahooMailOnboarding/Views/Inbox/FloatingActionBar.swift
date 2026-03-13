import SwiftUI

// MARK: - Floating Action Bar — Dark pill with search, contextual card, compose

struct FloatingActionBar: View {
    @State private var showContextCard = true
    @State private var isExpanded = false

    var body: some View {
        VStack(spacing: DesignTokens.Spacing.sm) {
            // Contextual card (Flight to Manchester)
            if showContextCard {
                ContextualCard(onDismiss: {
                    withAnimation(DesignTokens.Animation.springSmooth) {
                        showContextCard = false
                    }
                })
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }

            // Main FAB bar
            HStack(spacing: DesignTokens.Spacing.md) {
                // Search
                Button(action: {
                    HapticManager.shared.lightTap()
                }) {
                    HStack(spacing: DesignTokens.Spacing.xs) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 16, weight: .semibold))
                        if !isExpanded {
                            Text("Search mail")
                                .font(Typography.body(size: 14))
                        }
                    }
                    .foregroundColor(.white.opacity(0.7))
                }

                Spacer()

                // Compose button
                Button(action: {
                    HapticManager.shared.mediumTap()
                }) {
                    HStack(spacing: DesignTokens.Spacing.xs) {
                        Image(systemName: "square.and.pencil")
                            .font(.system(size: 16, weight: .semibold))
                        Text("Compose")
                            .font(Typography.semibold(size: 14))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, DesignTokens.Spacing.md)
                    .padding(.vertical, DesignTokens.Spacing.xs)
                    .background(
                        Capsule()
                            .fill(DesignTokens.brandPrimary)
                    )
                }
            }
            .padding(.horizontal, DesignTokens.Spacing.md)
            .padding(.vertical, DesignTokens.Spacing.sm)
            .background(
                Capsule()
                    .fill(Color(hex: 0x1D1D1F))
                    .shadow(color: .black.opacity(0.25), radius: 16, y: 8)
            )
        }
        .padding(.horizontal, DesignTokens.Spacing.md)
        .padding(.bottom, DesignTokens.Spacing.xs)
    }
}

// MARK: - Contextual Card (Flight info)

private struct ContextualCard: View {
    var onDismiss: () -> Void

    var body: some View {
        HStack(spacing: DesignTokens.Spacing.sm) {
            // Flight icon
            ZStack {
                RoundedRectangle(cornerRadius: DesignTokens.Radius.sm)
                    .fill(Color(hex: 0x2563EB).opacity(0.15))
                    .frame(width: 40, height: 40)

                Image(systemName: "airplane")
                    .font(.system(size: 18))
                    .foregroundColor(Color(hex: 0x2563EB))
            }

            // Flight details
            VStack(alignment: .leading, spacing: 1) {
                Text("Flight to Manchester")
                    .font(Typography.semibold(size: 14))
                    .foregroundColor(.white)

                Text("BA1442 · Mar 15 · 9:40 AM · LHR T5")
                    .font(Typography.caption(size: 12))
                    .foregroundColor(.white.opacity(0.6))
            }

            Spacer()

            // Dismiss
            Button(action: onDismiss) {
                Image(systemName: "xmark")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.white.opacity(0.5))
                    .frame(width: 24, height: 24)
                    .background(Circle().fill(.white.opacity(0.1)))
            }
        }
        .padding(DesignTokens.Spacing.sm)
        .background(
            RoundedRectangle(cornerRadius: DesignTokens.Radius.md)
                .fill(Color(hex: 0x2A2A2E))
                .shadow(color: .black.opacity(0.2), radius: 8, y: 4)
        )
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.2).ignoresSafeArea()
        VStack {
            Spacer()
            FloatingActionBar()
        }
    }
}
