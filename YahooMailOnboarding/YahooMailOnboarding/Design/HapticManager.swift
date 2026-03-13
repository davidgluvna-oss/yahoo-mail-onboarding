import UIKit

// MARK: - Haptic Feedback Manager
// Singleton wrapper for UIKit haptic generators

final class HapticManager {

    static let shared = HapticManager()

    private let lightImpact = UIImpactFeedbackGenerator(style: .light)
    private let mediumImpact = UIImpactFeedbackGenerator(style: .medium)
    private let heavyImpact = UIImpactFeedbackGenerator(style: .heavy)
    private let notification = UINotificationFeedbackGenerator()
    private let selection = UISelectionFeedbackGenerator()

    private init() {
        prepareAll()
    }

    // MARK: - Public API

    /// Light tap — card selection, toggle
    func lightTap() {
        lightImpact.impactOccurred()
        lightImpact.prepare()
    }

    /// Medium tap — button press, confirm
    func mediumTap() {
        mediumImpact.impactOccurred()
        mediumImpact.prepare()
    }

    /// Heavy tap — completion, celebration
    func heavyTap() {
        heavyImpact.impactOccurred()
        heavyImpact.prepare()
    }

    /// Success notification — task complete, account connected
    func success() {
        notification.notificationOccurred(.success)
        notification.prepare()
    }

    /// Warning notification
    func warning() {
        notification.notificationOccurred(.warning)
        notification.prepare()
    }

    /// Error notification
    func error() {
        notification.notificationOccurred(.error)
        notification.prepare()
    }

    /// Selection changed — picker, scrubbing
    func selectionChanged() {
        selection.selectionChanged()
        selection.prepare()
    }

    // MARK: - Private

    private func prepareAll() {
        lightImpact.prepare()
        mediumImpact.prepare()
        heavyImpact.prepare()
        notification.prepare()
        selection.prepare()
    }
}
