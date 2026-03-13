import SwiftUI

// MARK: - Typography System
// Maps to Figma type scale: DM Serif Display for brand, Inter for UI

struct Typography {

    // MARK: - Font Definitions

    /// Brand title — serif, large, bold (DM Serif Display fallback to Georgia)
    static func titleBrand(size: CGFloat = 32) -> Font {
        .custom("DMSerifDisplay-Regular", size: size, relativeTo: .largeTitle)
    }

    /// Section title — heavy weight
    static func title(size: CGFloat = 24) -> Font {
        .system(size: size, weight: .black, design: .default)
    }

    /// Body text
    static func body(size: CGFloat = 15) -> Font {
        .system(size: size, weight: .regular, design: .default)
    }

    /// Caption / small text
    static func caption(size: CGFloat = 13) -> Font {
        .system(size: size, weight: .regular, design: .default)
    }

    /// Button label
    static func button(size: CGFloat = 16) -> Font {
        .system(size: size, weight: .bold, design: .default)
    }

    /// Semibold variant
    static func semibold(size: CGFloat = 15) -> Font {
        .system(size: size, weight: .semibold, design: .default)
    }

    /// Mono for counters / numbers
    static func mono(size: CGFloat = 14) -> Font {
        .system(size: size, weight: .medium, design: .monospaced)
    }
}

// MARK: - View Modifiers

struct TitleBrandModifier: ViewModifier {
    var size: CGFloat = 32

    func body(content: Content) -> some View {
        content
            .font(.custom("Georgia-Bold", size: size, relativeTo: .largeTitle))
            .foregroundColor(DesignTokens.foregroundPrimary)
    }
}

struct TitleModifier: ViewModifier {
    var size: CGFloat = 24

    func body(content: Content) -> some View {
        content
            .font(Typography.title(size: size))
            .foregroundColor(DesignTokens.foregroundPrimary)
    }
}

struct BodyModifier: ViewModifier {
    var size: CGFloat = 15
    var color: Color = DesignTokens.foregroundPrimary

    func body(content: Content) -> some View {
        content
            .font(Typography.body(size: size))
            .foregroundColor(color)
    }
}

struct CaptionModifier: ViewModifier {
    var size: CGFloat = 13
    var color: Color = DesignTokens.foregroundSecondary

    func body(content: Content) -> some View {
        content
            .font(Typography.caption(size: size))
            .foregroundColor(color)
    }
}

struct ButtonTextModifier: ViewModifier {
    var size: CGFloat = 16

    func body(content: Content) -> some View {
        content
            .font(Typography.button(size: size))
            .foregroundColor(.white)
    }
}

// MARK: - View Extensions

extension View {
    func titleBrandStyle(size: CGFloat = 32) -> some View {
        modifier(TitleBrandModifier(size: size))
    }

    func titleStyle(size: CGFloat = 24) -> some View {
        modifier(TitleModifier(size: size))
    }

    func bodyStyle(size: CGFloat = 15, color: Color = DesignTokens.foregroundPrimary) -> some View {
        modifier(BodyModifier(size: size, color: color))
    }

    func captionStyle(size: CGFloat = 13, color: Color = DesignTokens.foregroundSecondary) -> some View {
        modifier(CaptionModifier(size: size, color: color))
    }

    func buttonTextStyle(size: CGFloat = 16) -> some View {
        modifier(ButtonTextModifier(size: size))
    }
}
