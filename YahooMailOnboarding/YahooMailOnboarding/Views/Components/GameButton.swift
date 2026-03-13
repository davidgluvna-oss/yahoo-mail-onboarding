import SwiftUI

// MARK: - Duolingo-style 3D Game Button

struct GameButton: View {
    let title: String
    var icon: String? = nil
    var style: GameButtonStyle = .primary
    var isEnabled: Bool = true
    var isLoading: Bool = false
    let action: () -> Void

    @State private var isPressed = false
    @State private var shineOffset: CGFloat = -200

    enum GameButtonStyle {
        case primary
        case secondary
        case ghost

        var backgroundColor: Color {
            switch self {
            case .primary: return DesignTokens.brandPrimary
            case .secondary: return DesignTokens.backgroundSecondary
            case .ghost: return .clear
            }
        }

        var shadowColor: Color {
            switch self {
            case .primary: return DesignTokens.brandDark
            case .secondary: return Color.black.opacity(0.1)
            case .ghost: return .clear
            }
        }

        var foregroundColor: Color {
            switch self {
            case .primary: return .white
            case .secondary: return DesignTokens.foregroundPrimary
            case .ghost: return DesignTokens.brandPrimary
            }
        }

        var shadowDepth: CGFloat {
            switch self {
            case .primary: return 5
            case .secondary: return 3
            case .ghost: return 0
            }
        }
    }

    var body: some View {
        Button(action: {
            guard isEnabled && !isLoading else { return }
            HapticManager.shared.mediumTap()
            action()
        }) {
            ZStack {
                // Shadow layer (3D depth)
                if style != .ghost {
                    RoundedRectangle(cornerRadius: DesignTokens.Radius.md)
                        .fill(style.shadowColor)
                        .offset(y: isPressed ? 1 : style.shadowDepth)
                }

                // Main button face
                RoundedRectangle(cornerRadius: DesignTokens.Radius.md)
                    .fill(isEnabled ? style.backgroundColor : style.backgroundColor.opacity(0.5))
                    .offset(y: isPressed ? style.shadowDepth - 1 : 0)
                    .overlay(
                        // Shine gradient
                        RoundedRectangle(cornerRadius: DesignTokens.Radius.md)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        .white.opacity(0.0),
                                        .white.opacity(style == .primary ? 0.15 : 0.0),
                                        .white.opacity(0.0)
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .offset(x: shineOffset, y: isPressed ? style.shadowDepth - 1 : 0)
                            .clipped()
                    )
                    .clipShape(RoundedRectangle(cornerRadius: DesignTokens.Radius.md))

                // Content
                HStack(spacing: DesignTokens.Spacing.xs) {
                    if isLoading {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: style.foregroundColor))
                            .scaleEffect(0.8)
                    } else {
                        if let icon = icon {
                            Image(systemName: icon)
                                .font(.system(size: 16, weight: .bold))
                        }
                        Text(title)
                            .font(Typography.button())
                    }
                }
                .foregroundColor(isEnabled ? style.foregroundColor : style.foregroundColor.opacity(0.5))
                .offset(y: isPressed ? style.shadowDepth - 1 : 0)
            }
            .frame(height: 56 + style.shadowDepth)
        }
        .buttonStyle(PlainButtonStyle())
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    withAnimation(.easeInOut(duration: 0.1)) {
                        isPressed = true
                    }
                }
                .onEnded { _ in
                    withAnimation(DesignTokens.Animation.springQuick) {
                        isPressed = false
                    }
                }
        )
        .disabled(!isEnabled || isLoading)
        .onAppear {
            withAnimation(
                .easeInOut(duration: 3.0)
                .repeatForever(autoreverses: false)
                .delay(1.0)
            ) {
                shineOffset = 400
            }
        }
    }
}

// MARK: - Text-only Button

struct TextButton: View {
    let title: String
    var color: Color = DesignTokens.foregroundSecondary
    let action: () -> Void

    var body: some View {
        Button(action: {
            HapticManager.shared.lightTap()
            action()
        }) {
            Text(title)
                .font(Typography.button())
                .foregroundColor(color)
                .padding(.vertical, DesignTokens.Spacing.sm)
        }
    }
}

#Preview {
    VStack(spacing: 24) {
        GameButton(title: "Get Started", icon: "arrow.right") {}
        GameButton(title: "Continue", style: .secondary) {}
        GameButton(title: "Skip for now", style: .ghost) {}
        GameButton(title: "Disabled", isEnabled: false) {}
        GameButton(title: "Loading...", isLoading: true) {}
    }
    .padding(24)
}
