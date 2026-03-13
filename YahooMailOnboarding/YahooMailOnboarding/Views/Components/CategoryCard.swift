import SwiftUI

// MARK: - Selectable Category Card

struct CategoryCard: View {
    let category: EmailCategory
    let isSelected: Bool
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            VStack(spacing: DesignTokens.Spacing.sm) {
                // Emoji with background circle
                ZStack {
                    Circle()
                        .fill(isSelected ? category.color.opacity(0.15) : DesignTokens.backgroundSecondary)
                        .frame(width: 56, height: 56)

                    Text(category.emoji)
                        .font(.system(size: 28))
                }

                // Label
                Text(category.label)
                    .font(Typography.semibold(size: 14))
                    .foregroundColor(DesignTokens.foregroundPrimary)

                // Description
                Text(category.description)
                    .font(Typography.caption(size: 11))
                    .foregroundColor(DesignTokens.foregroundSecondary)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, DesignTokens.Spacing.md)
            .padding(.horizontal, DesignTokens.Spacing.xs)
            .background(
                RoundedRectangle(cornerRadius: DesignTokens.Radius.lg)
                    .fill(isSelected ? category.lightColor : DesignTokens.backgroundPrimary)
            )
            .overlay(
                RoundedRectangle(cornerRadius: DesignTokens.Radius.lg)
                    .strokeBorder(
                        isSelected ? category.color : DesignTokens.border,
                        lineWidth: isSelected ? 2 : 1
                    )
            )
            .overlay(alignment: .topTrailing) {
                // Checkmark badge
                if isSelected {
                    ZStack {
                        Circle()
                            .fill(category.color)
                            .frame(width: 24, height: 24)

                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .offset(x: -8, y: 8)
                    .transition(.scale.combined(with: .opacity))
                }
            }
            .scaleEffect(isPressed ? 0.95 : 1.0)
            .animation(DesignTokens.Animation.springQuick, value: isSelected)
            .animation(DesignTokens.Animation.springQuick, value: isPressed)
        }
        .buttonStyle(PlainButtonStyle())
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded { _ in isPressed = false }
        )
    }
}

#Preview {
    HStack(spacing: 12) {
        CategoryCard(category: .personal, isSelected: true) {}
        CategoryCard(category: .finance, isSelected: false) {}
    }
    .padding()
}
