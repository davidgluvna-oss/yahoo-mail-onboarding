import SwiftUI
import UserNotifications

// MARK: - Streak Time Picker

struct StreakView: View {
    @EnvironmentObject var state: OnboardingState

    @State private var headerOpacity: Double = 0
    @State private var cardsOpacity: Double = 0
    @State private var showNotificationPrompt = false

    var body: some View {
        VStack(spacing: 0) {
            Spacer()
                .frame(height: DesignTokens.Spacing.xxl)

            // Header
            VStack(spacing: DesignTokens.Spacing.md) {
                // Streak flame
                ZStack {
                    Circle()
                        .fill(DesignTokens.streakOrange.opacity(0.15))
                        .frame(width: 80, height: 80)

                    Text("🔥")
                        .font(.system(size: 44))
                }

                VStack(spacing: DesignTokens.Spacing.xs) {
                    Text("Build your streak")
                        .titleStyle(size: 26)

                    Text("When do you want to check your inbox?\nWe'll send a gentle nudge.")
                        .bodyStyle(color: DesignTokens.foregroundSecondary)
                        .multilineTextAlignment(.center)
                        .lineSpacing(2)
                }
            }
            .opacity(headerOpacity)

            Spacer()
                .frame(height: DesignTokens.Spacing.xxl)

            // Time cards
            VStack(spacing: DesignTokens.Spacing.sm) {
                ForEach(Array(StreakTime.allCases.enumerated()), id: \.element.id) { index, time in
                    StreakTimeCard(
                        time: time,
                        isSelected: state.streakTime == time
                    ) {
                        withAnimation(DesignTokens.Animation.springQuick) {
                            state.selectStreakTime(time)
                        }
                    }
                    .opacity(cardsOpacity)
                    .offset(y: cardsOpacity == 0 ? 16 : 0)
                    .animation(
                        DesignTokens.Animation.springSmooth.delay(0.2 + Double(index) * 0.08),
                        value: cardsOpacity
                    )
                }
            }
            .padding(.horizontal, DesignTokens.Spacing.lg)

            Spacer()

            // CTA
            VStack(spacing: DesignTokens.Spacing.sm) {
                GameButton(
                    title: "Set Reminder",
                    icon: "bell.fill",
                    isEnabled: state.streakTime != nil
                ) {
                    requestNotificationPermission()
                }

                TextButton(title: "Maybe later") {
                    state.navigateTo(.byoi)
                }
            }
            .padding(.horizontal, DesignTokens.Spacing.lg)
            .padding(.bottom, DesignTokens.Spacing.lg)
        }
        .background(DesignTokens.backgroundPrimary.ignoresSafeArea())
        .onAppear {
            withAnimation(.easeOut(duration: 0.5).delay(0.1)) {
                headerOpacity = 1.0
            }
            withAnimation(.easeOut(duration: 0.5).delay(0.2)) {
                cardsOpacity = 1.0
            }
        }
    }

    // MARK: - Notification Permission

    private func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert, .badge, .sound]
        ) { granted, error in
            DispatchQueue.main.async {
                if granted {
                    HapticManager.shared.success()
                    scheduleStreakReminder()
                }
                state.navigateTo(.byoi)
            }
        }
    }

    private func scheduleStreakReminder() {
        guard let streakTime = state.streakTime else { return }

        let content = UNMutableNotificationContent()
        content.title = "Time to check your inbox! 🔥"
        content.body = "Keep your streak alive — your \(streakTime.label.lowercased()) check-in is waiting."
        content.sound = .default

        var dateComponents = DateComponents()
        switch streakTime {
        case .morning: dateComponents.hour = 8
        case .midday: dateComponents.hour = 12
        case .evening: dateComponents.hour = 18
        }

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(
            identifier: "streak_reminder",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request)
    }
}

// MARK: - Streak Time Card

private struct StreakTimeCard: View {
    let time: StreakTime
    let isSelected: Bool
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: DesignTokens.Spacing.md) {
                // Emoji
                Text(time.emoji)
                    .font(.system(size: 32))
                    .frame(width: 48)

                // Text
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: DesignTokens.Spacing.xs) {
                        Text(time.label)
                            .font(Typography.semibold(size: 16))
                            .foregroundColor(DesignTokens.foregroundPrimary)

                        Text(time.timeRange)
                            .font(Typography.caption(size: 13))
                            .foregroundColor(DesignTokens.foregroundTertiary)
                    }

                    Text(time.description)
                        .font(Typography.caption())
                        .foregroundColor(DesignTokens.foregroundSecondary)
                }

                Spacer()

                // Selection indicator
                ZStack {
                    Circle()
                        .strokeBorder(
                            isSelected ? DesignTokens.streakOrange : DesignTokens.border,
                            lineWidth: isSelected ? 2 : 1.5
                        )
                        .frame(width: 24, height: 24)

                    if isSelected {
                        Circle()
                            .fill(DesignTokens.streakOrange)
                            .frame(width: 14, height: 14)
                            .transition(.scale)
                    }
                }
            }
            .padding(DesignTokens.Spacing.md)
            .background(
                RoundedRectangle(cornerRadius: DesignTokens.Radius.lg)
                    .fill(isSelected
                        ? DesignTokens.streakOrange.opacity(0.06)
                        : DesignTokens.backgroundPrimary
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: DesignTokens.Radius.lg)
                    .strokeBorder(
                        isSelected ? DesignTokens.streakOrange : DesignTokens.border,
                        lineWidth: isSelected ? 2 : 1
                    )
            )
            .scaleEffect(isPressed ? 0.98 : 1.0)
        }
        .buttonStyle(PlainButtonStyle())
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    withAnimation(.easeInOut(duration: 0.1)) { isPressed = true }
                }
                .onEnded { _ in
                    withAnimation(DesignTokens.Animation.springQuick) { isPressed = false }
                }
        )
    }
}

#Preview {
    StreakView()
        .environmentObject(OnboardingState())
}
