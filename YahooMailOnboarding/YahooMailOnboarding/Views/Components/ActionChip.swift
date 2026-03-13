import SwiftUI

// MARK: - Action Chip (pill button)

struct ActionChip: View {
    let data: ActionChipData
    var action: (() -> Void)? = nil

    var body: some View {
        Button(action: {
            HapticManager.shared.lightTap()
            action?()
        }) {
            HStack(spacing: DesignTokens.Spacing.xxs) {
                if let icon = data.icon {
                    Image(systemName: icon)
                        .font(.system(size: 11, weight: .semibold))
                }
                Text(data.label)
                    .font(Typography.caption(size: 12))
                    .fontWeight(.semibold)
            }
            .foregroundColor(data.variant.foregroundColor)
            .padding(.horizontal, DesignTokens.Spacing.sm)
            .padding(.vertical, DesignTokens.Spacing.xxs + 2)
            .background(
                Capsule()
                    .fill(data.variant.backgroundColor)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Inline Chip (non-interactive)

struct InlineChip: View {
    let label: String
    var color: Color = DesignTokens.brandPrimary

    var body: some View {
        Text(label)
            .font(Typography.caption(size: 11))
            .fontWeight(.semibold)
            .foregroundColor(color)
            .padding(.horizontal, DesignTokens.Spacing.xs)
            .padding(.vertical, 3)
            .background(
                Capsule()
                    .fill(color.opacity(0.1))
            )
    }
}

#Preview {
    VStack(spacing: 12) {
        ActionChip(data: ActionChipData(label: "Track Flight", icon: "airplane", variant: .purple))
        ActionChip(data: ActionChipData(label: "Add to Calendar", icon: "calendar", variant: .neutral))
        InlineChip(label: "3 new")
    }
}
