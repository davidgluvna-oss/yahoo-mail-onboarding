import SwiftUI

// MARK: - Email Row — Unread dot, sender, time, star, preview, chip

struct EmailRowView: View {
    let email: EmailItem

    @State private var isStarred: Bool = false
    @State private var isPressed = false

    var body: some View {
        HStack(alignment: .top, spacing: DesignTokens.Spacing.sm) {
            // Unread dot
            Circle()
                .fill(email.isUnread ? DesignTokens.unreadDot : Color.clear)
                .frame(width: 8, height: 8)
                .padding(.top, 8)

            // Avatar
            ZStack {
                Circle()
                    .fill(email.senderColor.opacity(0.15))
                    .frame(width: 40, height: 40)

                Text(email.senderInitials)
                    .font(Typography.semibold(size: 14))
                    .foregroundColor(email.senderColor)
            }

            // Content
            VStack(alignment: .leading, spacing: DesignTokens.Spacing.xxs) {
                // Sender + time row
                HStack {
                    Text(email.sender)
                        .font(email.isUnread ? Typography.semibold(size: 15) : Typography.body(size: 15))
                        .foregroundColor(DesignTokens.foregroundPrimary)
                        .lineLimit(1)

                    Spacer()

                    Text(email.time)
                        .font(Typography.caption(size: 12))
                        .foregroundColor(DesignTokens.foregroundTertiary)
                }

                // Subject
                Text(email.subject)
                    .font(email.isUnread ? Typography.semibold(size: 14) : Typography.body(size: 14))
                    .foregroundColor(DesignTokens.foregroundPrimary)
                    .lineLimit(1)

                // Preview
                Text(email.preview)
                    .font(Typography.caption(size: 13))
                    .foregroundColor(DesignTokens.foregroundSecondary)
                    .lineLimit(2)
                    .lineSpacing(1)

                // Action chip
                if let chip = email.chip {
                    ActionChip(data: chip)
                        .padding(.top, DesignTokens.Spacing.xxs)
                }
            }

            // Star button
            Button(action: {
                withAnimation(DesignTokens.Animation.springQuick) {
                    isStarred.toggle()
                }
                HapticManager.shared.lightTap()
            }) {
                Image(systemName: isStarred || email.isStarred ? "star.fill" : "star")
                    .font(.system(size: 16))
                    .foregroundColor(
                        isStarred || email.isStarred
                            ? Color(hex: 0xFBBF24)
                            : DesignTokens.foregroundTertiary
                    )
            }
            .buttonStyle(PlainButtonStyle())
            .padding(.top, 4)
        }
        .padding(.vertical, DesignTokens.Spacing.sm)
        .padding(.horizontal, DesignTokens.Spacing.md)
        .background(
            RoundedRectangle(cornerRadius: 0)
                .fill(isPressed ? DesignTokens.backgroundSecondary.opacity(0.5) : .clear)
        )
        .contentShape(Rectangle())
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(EmailItem.sampleEmails.prefix(3)) { email in
            EmailRowView(email: email)
            Divider()
                .padding(.leading, 68)
        }
    }
}
