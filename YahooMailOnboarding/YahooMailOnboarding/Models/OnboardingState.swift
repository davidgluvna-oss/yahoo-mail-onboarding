import SwiftUI
import Combine

// MARK: - Streak Time

enum StreakTime: String, CaseIterable, Identifiable, Codable {
    case morning
    case midday
    case evening

    var id: String { rawValue }

    var emoji: String {
        switch self {
        case .morning: return "🌅"
        case .midday: return "☀️"
        case .evening: return "🌙"
        }
    }

    var label: String {
        switch self {
        case .morning: return "Morning"
        case .midday: return "Midday"
        case .evening: return "Evening"
        }
    }

    var timeRange: String {
        switch self {
        case .morning: return "7 – 9 AM"
        case .midday: return "12 – 1 PM"
        case .evening: return "6 – 8 PM"
        }
    }

    var description: String {
        switch self {
        case .morning: return "Start your day with a clean inbox"
        case .midday: return "Quick check between meetings"
        case .evening: return "Wind down and clear the queue"
        }
    }
}

// MARK: - Connected Account

struct ConnectedAccount: Identifiable, Codable {
    let id: String
    let provider: AccountProvider
    let email: String
    let displayName: String

    enum AccountProvider: String, Codable {
        case gmail
        case outlook

        var label: String {
            switch self {
            case .gmail: return "Gmail"
            case .outlook: return "Outlook"
            }
        }

        var icon: String {
            switch self {
            case .gmail: return "envelope.fill"
            case .outlook: return "envelope.badge.fill"
            }
        }

        var color: Color {
            switch self {
            case .gmail: return Color(hex: 0xEA4335)
            case .outlook: return Color(hex: 0x0078D4)
            }
        }
    }
}

// MARK: - Building Step

struct BuildingStep: Identifiable {
    let id = UUID()
    let label: String
    let emoji: String
    var isComplete: Bool = false
    var isActive: Bool = false
}

// MARK: - Onboarding State

final class OnboardingState: ObservableObject {

    // MARK: Navigation
    @Published var currentScreen: OnboardingScreen = .hook
    @Published var progress: Double = 0.0

    // MARK: Categories
    @Published var selectedCategories: [EmailCategory] = []

    // MARK: Deep Dive
    @Published var deepDiveQuestions: [DeepDiveQuestion] = []
    @Published var deepDiveAnswers: [DeepDiveAnswer] = []
    @Published var currentQuestionIndex: Int = 0

    // MARK: Streak
    @Published var streakTime: StreakTime? = nil

    // MARK: BYOI
    @Published var connectedAccounts: [ConnectedAccount] = []

    // MARK: Building
    @Published var buildingSteps: [BuildingStep] = [
        BuildingStep(label: "Analyzing your preferences", emoji: "🧠"),
        BuildingStep(label: "Sorting your categories", emoji: "📂"),
        BuildingStep(label: "Setting up smart filters", emoji: "✨"),
        BuildingStep(label: "Personalizing your inbox", emoji: "🎨"),
        BuildingStep(label: "Almost there...", emoji: "🚀")
    ]

    // MARK: Computed

    var totalScreens: Int { OnboardingScreen.allCases.count }

    var currentQuestionNumber: Int {
        currentQuestionIndex + 1
    }

    var totalQuestions: Int {
        deepDiveQuestions.count
    }

    var hasMoreQuestions: Bool {
        currentQuestionIndex < deepDiveQuestions.count - 1
    }

    // MARK: - Actions

    func toggleCategory(_ category: EmailCategory) {
        if let index = selectedCategories.firstIndex(of: category) {
            selectedCategories.remove(at: index)
        } else {
            selectedCategories.append(category)
        }
        HapticManager.shared.lightTap()
    }

    func isCategorySelected(_ category: EmailCategory) -> Bool {
        selectedCategories.contains(category)
    }

    func generateDeepDiveQuestions() {
        deepDiveQuestions = DeepDiveQuestion.questions(for: selectedCategories)
        currentQuestionIndex = 0
        deepDiveAnswers = []
    }

    func answerCurrentQuestion(with option: String) {
        guard currentQuestionIndex < deepDiveQuestions.count else { return }
        let question = deepDiveQuestions[currentQuestionIndex]
        let answer = DeepDiveAnswer(category: question.category, selectedOption: option)
        deepDiveAnswers.append(answer)
        HapticManager.shared.selectionChanged()
    }

    func advanceQuestion() {
        if hasMoreQuestions {
            currentQuestionIndex += 1
        }
    }

    func selectStreakTime(_ time: StreakTime) {
        streakTime = time
        HapticManager.shared.mediumTap()
    }

    func connectAccount(_ account: ConnectedAccount) {
        connectedAccounts.append(account)
        HapticManager.shared.success()
    }

    func navigateTo(_ screen: OnboardingScreen) {
        withAnimation(DesignTokens.Animation.springSmooth) {
            currentScreen = screen
            progress = Double(screen.index) / Double(totalScreens - 1)
        }
    }

    func nextScreen() {
        guard let next = currentScreen.next else { return }
        navigateTo(next)
    }

    func previousScreen() {
        guard let prev = currentScreen.previous else { return }
        navigateTo(prev)
    }
}
