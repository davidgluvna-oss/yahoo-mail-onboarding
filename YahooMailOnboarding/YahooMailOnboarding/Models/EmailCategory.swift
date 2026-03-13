import SwiftUI

// MARK: - Email Category

enum EmailCategory: String, CaseIterable, Identifiable, Codable {
    case personal
    case finance
    case shopping
    case career
    case social
    case newsletters

    var id: String { rawValue }

    var emoji: String {
        switch self {
        case .personal: return "💌"
        case .finance: return "💰"
        case .shopping: return "🛍️"
        case .career: return "💼"
        case .social: return "👥"
        case .newsletters: return "📰"
        }
    }

    var label: String {
        switch self {
        case .personal: return "Personal"
        case .finance: return "Finance"
        case .shopping: return "Shopping"
        case .career: return "Career"
        case .social: return "Social"
        case .newsletters: return "Newsletters"
        }
    }

    var description: String {
        switch self {
        case .personal: return "Friends, family & personal"
        case .finance: return "Banks, bills & investments"
        case .shopping: return "Orders, deals & receipts"
        case .career: return "Jobs, networking & work"
        case .social: return "Social media & communities"
        case .newsletters: return "Subscriptions & digests"
        }
    }

    var color: Color {
        switch self {
        case .personal: return Color(hex: 0xEC4899)
        case .finance: return Color(hex: 0x16A34A)
        case .shopping: return Color(hex: 0xF97316)
        case .career: return Color(hex: 0x3B82F6)
        case .social: return Color(hex: 0x8B5CF6)
        case .newsletters: return Color(hex: 0x6366F1)
        }
    }

    var lightColor: Color {
        switch self {
        case .personal: return Color(hex: 0xFCE7F3)
        case .finance: return Color(hex: 0xDCFCE7)
        case .shopping: return Color(hex: 0xFFF7ED)
        case .career: return Color(hex: 0xDBEAFE)
        case .social: return Color(hex: 0xEDE9FE)
        case .newsletters: return Color(hex: 0xE0E7FF)
        }
    }
}
