import SwiftUI

// MARK: - Content View — Root navigation container

struct ContentView: View {
    @StateObject private var state = OnboardingState()
    @StateObject private var flowManager = OnboardingFlowManager()

    var body: some View {
        ZStack {
            // Current screen
            screenView(for: state.currentScreen)
                .transition(state.currentScreen.transition)
                .id(state.currentScreen)

            // Top progress bar (for onboarding screens)
            if state.currentScreen.showsProgressBar {
                VStack {
                    OnboardingNavBar(state: state, flowManager: flowManager)
                    Spacer()
                }
            }
        }
        .environmentObject(state)
        .animation(DesignTokens.Animation.springSmooth, value: state.currentScreen)
    }

    @ViewBuilder
    private func screenView(for screen: OnboardingScreen) -> some View {
        switch screen {
        case .hook:
            HookView()
        case .categories:
            CategoriesView()
                .padding(.top, 52) // Space for nav bar
        case .deepDive:
            DeepDiveView()
                .padding(.top, 52)
        case .streak:
            StreakView()
                .padding(.top, 52)
        case .byoi:
            BYOIView()
                .padding(.top, 52)
        case .building:
            BuildingView()
        case .celebration:
            CelebrationView()
        case .inbox:
            InboxView()
        }
    }
}

// MARK: - Onboarding Nav Bar

private struct OnboardingNavBar: View {
    @ObservedObject var state: OnboardingState
    let flowManager: OnboardingFlowManager

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                // Back button
                Button(action: {
                    HapticManager.shared.lightTap()
                    state.previousScreen()
                }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(DesignTokens.foregroundPrimary)
                        .frame(width: 44, height: 44)
                }
                .opacity(state.currentScreen != .hook ? 1 : 0)

                // Progress bar
                ProgressBar(
                    progress: state.currentScreen.progressValue,
                    height: 4
                )
                .padding(.horizontal, DesignTokens.Spacing.sm)

                // Screen counter
                Text("\(state.currentScreen.index + 1)/\(OnboardingScreen.allCases.count)")
                    .font(Typography.mono(size: 12))
                    .foregroundColor(DesignTokens.foregroundTertiary)
                    .frame(width: 44, alignment: .trailing)
            }
            .padding(.horizontal, DesignTokens.Spacing.xs)
            .padding(.top, DesignTokens.Spacing.xxs)
        }
        .background(
            DesignTokens.backgroundPrimary
                .opacity(0.95)
                .ignoresSafeArea(edges: .top)
        )
    }
}

#Preview {
    ContentView()
}
