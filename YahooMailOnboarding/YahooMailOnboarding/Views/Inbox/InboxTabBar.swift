import SwiftUI

// MARK: - Inbox Tab Bar — All / Primary / Offers / Other

struct InboxTabBar: View {
    @Binding var selectedTab: InboxTab
    var onSelectAction: (() -> Void)? = nil

    @Namespace private var tabAnimation

    var body: some View {
        HStack(spacing: 0) {
            // Tabs
            HStack(spacing: DesignTokens.Spacing.xxs) {
                ForEach(InboxTab.allCases) { tab in
                    TabPill(
                        tab: tab,
                        isSelected: selectedTab == tab,
                        namespace: tabAnimation
                    ) {
                        withAnimation(DesignTokens.Animation.springQuick) {
                            selectedTab = tab
                        }
                        HapticManager.shared.selectionChanged()
                    }
                }
            }

            Spacer()

            // Select button
            Button(action: {
                HapticManager.shared.lightTap()
                onSelectAction?()
            }) {
                Text("Select")
                    .font(Typography.semibold(size: 14))
                    .foregroundColor(DesignTokens.brandPrimary)
            }
        }
        .padding(.horizontal, DesignTokens.Spacing.md)
        .padding(.vertical, DesignTokens.Spacing.xs)
    }
}

// MARK: - Tab Pill

private struct TabPill: View {
    let tab: InboxTab
    let isSelected: Bool
    let namespace: Namespace.ID
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: DesignTokens.Spacing.xxs) {
                Text(tab.rawValue)
                    .font(Typography.semibold(size: 13))
                    .foregroundColor(isSelected ? .white : DesignTokens.foregroundSecondary)

                if tab.count > 0 && isSelected {
                    Text("\(tab.count)")
                        .font(Typography.mono(size: 11))
                        .foregroundColor(.white.opacity(0.8))
                        .padding(.horizontal, 5)
                        .padding(.vertical, 1)
                        .background(
                            Capsule()
                                .fill(.white.opacity(0.2))
                        )
                        .transition(.scale.combined(with: .opacity))
                }
            }
            .padding(.horizontal, DesignTokens.Spacing.sm)
            .padding(.vertical, DesignTokens.Spacing.xs)
            .background {
                if isSelected {
                    Capsule()
                        .fill(DesignTokens.foregroundPrimary)
                        .matchedGeometryEffect(id: "activeTab", in: namespace)
                }
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    struct Preview: View {
        @State var tab: InboxTab = .all
        var body: some View {
            InboxTabBar(selectedTab: $tab)
        }
    }
    return Preview()
}
