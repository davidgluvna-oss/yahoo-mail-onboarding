import SwiftUI

// MARK: - Onboarding Screen

enum OnboardingScreen: String, CaseIterable, Identifiable {
    case hook
    case categories
    case deepDive
    case streak
    case byoi
    case building
    case celebration
    case inbox

    var id: String { rawValue }

    var index: Int {
        OnboardingScreen.allCases.firstIndex(of: self) ?? 0
    }

    var next: OnboardingScreen? {
        let all = OnboardingScreen.allCases
        let idx = index
        return idx < all.count - 1 ? all[idx + 1] : nil
    }

    var previous: OnboardingScreen? {
        let all = OnboardingScreen.allCases
        let idx = index
        return idx > 0 ? all[idx - 1] : nil
    }

    var showsProgressBar: Bool {
        switch self {
        case .hook, .building, .celebration, .inbox:
            return false
        default:
            return true
        }
    }

    /// Progress value for the onboarding flow (0 to 1) excluding non-progress screens
    var progressValue: Double {
        switch self {
        case .hook: return 0.0
        case .categories: return 0.15
        case .deepDive: return 0.35
        case .streak: return 0.55
        case .byoi: return 0.75
        case .building: return 0.9
        case .celebration: return 1.0
        case .inbox: return 1.0
        }
    }

    var transition: AnyTransition {
        .asymmetric(
            insertion: .move(edge: .trailing).combined(with: .opacity),
            removal: .move(edge: .leading).combined(with: .opacity)
        )
    }
}

// MARK: - Flow Manager

final class OnboardingFlowManager: ObservableObject {

    @Published var screenHistory: [OnboardingScreen] = [.hook]

    var canGoBack: Bool {
        screenHistory.count > 1
    }

    func push(_ screen: OnboardingScreen) {
        screenHistory.append(screen)
    }

    func pop() -> OnboardingScreen? {
        guard screenHistory.count > 1 else { return nil }
        screenHistory.removeLast()
        return screenHistory.last
    }

    func reset() {
        screenHistory = [.hook]
    }
}
