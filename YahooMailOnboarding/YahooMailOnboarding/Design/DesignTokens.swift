import SwiftUI

// MARK: - Design Tokens
// Extracted from Figma "Final Orbit Designs"

struct DesignTokens {

    // MARK: Brand Colors
    static let brandPrimary = Color(hex: 0x7D2EFF)
    static let brandDark = Color(hex: 0x5B21B6)
    static let brandLight = Color(hex: 0xA78BFA)

    // MARK: Background Colors
    static let backgroundPrimary = Color.white
    static let backgroundSecondary = Color(hex: 0xF5F5F5)
    static let backgroundTint = Color(hex: 0xF9F7FF)

    // MARK: Border
    static let border = Color(hex: 0xEDE9FE)

    // MARK: Foreground Colors
    static let foregroundPrimary = Color(hex: 0x1D1D1F)
    static let foregroundSecondary = Color(hex: 0x1D1D1F).opacity(0.5)
    static let foregroundTertiary = Color(hex: 0x1D1D1F).opacity(0.61)

    // MARK: Semantic Colors
    static let success = Color(hex: 0x16A34A)
    static let streakOrange = Color(hex: 0xF97316)
    static let unreadDot = Color(hex: 0x7D2EFF)

    // MARK: Gradient
    static let brandGradient = LinearGradient(
        colors: [brandPrimary, brandDark],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let shimmerGradient = LinearGradient(
        colors: [
            Color.white.opacity(0.0),
            Color.white.opacity(0.4),
            Color.white.opacity(0.0)
        ],
        startPoint: .leading,
        endPoint: .trailing
    )

    // MARK: Spacing
    struct Spacing {
        static let xxs: CGFloat = 4
        static let xs: CGFloat = 8
        static let sm: CGFloat = 12
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
        static let xxxl: CGFloat = 64
    }

    // MARK: Corner Radii
    struct Radius {
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 24
        static let pill: CGFloat = 100
    }

    // MARK: Shadows
    struct Shadow {
        static let sm = ShadowStyle(color: .black.opacity(0.06), radius: 4, x: 0, y: 2)
        static let md = ShadowStyle(color: .black.opacity(0.08), radius: 8, x: 0, y: 4)
        static let lg = ShadowStyle(color: .black.opacity(0.12), radius: 16, x: 0, y: 8)
        static let button = ShadowStyle(color: brandDark.opacity(0.3), radius: 0, x: 0, y: 4)
    }

    // MARK: Animation
    struct Animation {
        static let springBouncy = SwiftUI.Animation.spring(response: 0.4, dampingFraction: 0.65)
        static let springSmooth = SwiftUI.Animation.spring(response: 0.5, dampingFraction: 0.8)
        static let springQuick = SwiftUI.Animation.spring(response: 0.3, dampingFraction: 0.7)
        static let easeOutMedium = SwiftUI.Animation.easeOut(duration: 0.3)
        static let easeInOutSlow = SwiftUI.Animation.easeInOut(duration: 0.6)
    }
}

// MARK: - Shadow Style Helper

struct ShadowStyle {
    let color: Color
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat
}

extension View {
    func shadow(_ style: ShadowStyle) -> some View {
        self.shadow(color: style.color, radius: style.radius, x: style.x, y: style.y)
    }
}

// MARK: - Color Hex Extension

extension Color {
    init(hex: UInt, opacity: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue: Double(hex & 0xFF) / 255.0,
            opacity: opacity
        )
    }
}
