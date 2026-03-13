import SwiftUI

// MARK: - Email Item

struct EmailItem: Identifiable {
    let id = UUID()
    let sender: String
    let senderInitials: String
    let senderColor: Color
    let subject: String
    let preview: String
    let time: String
    let isUnread: Bool
    let isStarred: Bool
    let chip: ActionChipData?
    let tab: InboxTab

    init(
        sender: String,
        senderInitials: String,
        senderColor: Color,
        subject: String,
        preview: String,
        time: String,
        isUnread: Bool = false,
        isStarred: Bool = false,
        chip: ActionChipData? = nil,
        tab: InboxTab = .all
    ) {
        self.sender = sender
        self.senderInitials = senderInitials
        self.senderColor = senderColor
        self.subject = subject
        self.preview = preview
        self.time = time
        self.isUnread = isUnread
        self.isStarred = isStarred
        self.chip = chip
        self.tab = tab
    }
}

// MARK: - Action Chip Data

struct ActionChipData: Identifiable {
    let id = UUID()
    let label: String
    let icon: String?
    let variant: ActionChipVariant

    enum ActionChipVariant {
        case purple
        case neutral

        var backgroundColor: Color {
            switch self {
            case .purple: return DesignTokens.brandPrimary.opacity(0.1)
            case .neutral: return DesignTokens.backgroundSecondary
            }
        }

        var foregroundColor: Color {
            switch self {
            case .purple: return DesignTokens.brandPrimary
            case .neutral: return DesignTokens.foregroundPrimary
            }
        }
    }
}

// MARK: - Inbox Tab

enum InboxTab: String, CaseIterable, Identifiable {
    case all = "All"
    case primary = "Primary"
    case offers = "Offers"
    case other = "Other"

    var id: String { rawValue }

    var count: Int {
        switch self {
        case .all: return 24
        case .primary: return 8
        case .offers: return 12
        case .other: return 4
        }
    }
}

// MARK: - Sample Data

extension EmailItem {
    static let sampleEmails: [EmailItem] = [
        EmailItem(
            sender: "British Airways",
            senderInitials: "BA",
            senderColor: Color(hex: 0x2563EB),
            subject: "Your flight to Manchester",
            preview: "Booking confirmed — BA1442, Mar 15, 9:40 AM from LHR Terminal 5",
            time: "10:32 AM",
            isUnread: true,
            chip: ActionChipData(label: "Track Flight", icon: "airplane", variant: .purple),
            tab: .primary
        ),
        EmailItem(
            sender: "Stripe",
            senderInitials: "S",
            senderColor: Color(hex: 0x6366F1),
            subject: "Your March payout is ready",
            preview: "Your payout of $4,280.50 has been initiated and will arrive in 2 business days.",
            time: "9:15 AM",
            isUnread: true,
            chip: ActionChipData(label: "View Details", icon: nil, variant: .purple),
            tab: .primary
        ),
        EmailItem(
            sender: "Sarah Chen",
            senderInitials: "SC",
            senderColor: Color(hex: 0xEC4899),
            subject: "Re: Weekend plans",
            preview: "That sounds great! Let's meet at the coffee shop around 11. I'll bring the...",
            time: "8:47 AM",
            isUnread: true,
            tab: .primary
        ),
        EmailItem(
            sender: "Amazon",
            senderInitials: "A",
            senderColor: Color(hex: 0xF97316),
            subject: "Your order has shipped",
            preview: "Your package with Sony WH-1000XM5 is on its way. Expected delivery: Thursday",
            time: "Yesterday",
            isUnread: false,
            chip: ActionChipData(label: "Track Package", icon: "shippingbox", variant: .neutral),
            tab: .offers
        ),
        EmailItem(
            sender: "GitHub",
            senderInitials: "GH",
            senderColor: Color(hex: 0x1F2937),
            subject: "[yahoo/orbit] PR #847 merged",
            preview: "feat: implement new inbox tab bar component — merged by @designeng into main",
            time: "Yesterday",
            isUnread: false,
            tab: .other
        ),
        EmailItem(
            sender: "Uber Eats",
            senderInitials: "UE",
            senderColor: Color(hex: 0x16A34A),
            subject: "50% off your next order",
            preview: "We miss you! Use code COMEBACK50 for 50% off your next order. Valid until...",
            time: "Yesterday",
            isUnread: false,
            tab: .offers
        ),
        EmailItem(
            sender: "Cal.com",
            senderInitials: "C",
            senderColor: Color(hex: 0x3B82F6),
            subject: "New booking: Design Review",
            preview: "Alex Rivera booked a 30-min Design Review with you on Thursday at 2:00 PM PST",
            time: "Mar 11",
            isUnread: false,
            chip: ActionChipData(label: "Add to Calendar", icon: "calendar", variant: .neutral),
            tab: .primary
        ),
        EmailItem(
            sender: "The Hustle",
            senderInitials: "TH",
            senderColor: Color(hex: 0x8B5CF6),
            subject: "AI just changed hiring forever",
            preview: "Plus: Why your grocery bill is about to drop, and the startup that raised $2B...",
            time: "Mar 11",
            isUnread: false,
            tab: .other
        ),
        EmailItem(
            sender: "Figma",
            senderInitials: "F",
            senderColor: Color(hex: 0xA855F7),
            subject: "Someone commented on your design",
            preview: "Jamie left a comment on 'Orbit Inbox — Final': \"Love the tab bar treatment!\"",
            time: "Mar 10",
            isUnread: false,
            tab: .other
        ),
        EmailItem(
            sender: "Nike",
            senderInitials: "N",
            senderColor: Color(hex: 0x1F2937),
            subject: "New arrivals just dropped",
            preview: "Fresh kicks for spring. Air Max DN in three new colorways — shop now before...",
            time: "Mar 10",
            isUnread: false,
            tab: .offers
        )
    ]
}
