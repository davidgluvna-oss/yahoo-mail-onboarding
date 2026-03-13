import SwiftUI

// MARK: - Building Screen — Animated progress checklist

struct BuildingView: View {
    @EnvironmentObject var state: OnboardingState

    @State private var headerOpacity: Double = 0
    @State private var overallProgress: Double = 0.0
    @State private var activeStepIndex: Int = -1
    @State private var isComplete = false

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            // Header
            VStack(spacing: DesignTokens.Spacing.md) {
                Text("🏗️")
                    .font(.system(size: 56))
                    .opacity(headerOpacity)

                VStack(spacing: DesignTokens.Spacing.xs) {
                    Text("Building your inbox")
                        .titleStyle(size: 26)

                    Text("Sit tight — we're personalizing\neverything just for you.")
                        .bodyStyle(color: DesignTokens.foregroundSecondary)
                        .multilineTextAlignment(.center)
                        .lineSpacing(2)
                }
                .opacity(headerOpacity)
            }

            Spacer()
                .frame(height: DesignTokens.Spacing.xxl)

            // Overall progress bar
            VStack(spacing: DesignTokens.Spacing.xs) {
                ProgressBar(progress: overallProgress, height: 8)
                    .padding(.horizontal, DesignTokens.Spacing.lg)

                HStack {
                    Spacer()
                    Text("\(Int(overallProgress * 100))%")
                        .font(Typography.mono(size: 13))
                        .foregroundColor(DesignTokens.foregroundTertiary)
                }
                .padding(.horizontal, DesignTokens.Spacing.lg)
            }

            Spacer()
                .frame(height: DesignTokens.Spacing.lg)

            // Checklist
            VStack(spacing: DesignTokens.Spacing.sm) {
                ForEach(Array(state.buildingSteps.enumerated()), id: \.element.id) { index, step in
                    BuildingStepRow(
                        step: step,
                        isActive: index == activeStepIndex,
                        isComplete: index < activeStepIndex || isComplete
                    )
                    .padding(.horizontal, DesignTokens.Spacing.lg)
                }
            }

            Spacer()

            // Auto-advance or manual button when done
            if isComplete {
                GameButton(title: "See your inbox", icon: "sparkles") {
                    state.navigateTo(.celebration)
                }
                .padding(.horizontal, DesignTokens.Spacing.lg)
                .padding(.bottom, DesignTokens.Spacing.lg)
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .background(DesignTokens.backgroundPrimary.ignoresSafeArea())
        .onAppear {
            withAnimation(.easeOut(duration: 0.4)) {
                headerOpacity = 1.0
            }
            startBuildSequence()
        }
    }

    // MARK: - Build Sequence Animation

    private func startBuildSequence() {
        let stepCount = state.buildingSteps.count
        let stepDuration: Double = 0.8

        for i in 0..<stepCount {
            let delay = 0.5 + (Double(i) * stepDuration)

            // Activate step
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                withAnimation(DesignTokens.Animation.springSmooth) {
                    activeStepIndex = i
                    state.buildingSteps[i].isActive = true
                }
                HapticManager.shared.lightTap()
            }

            // Progress bar
            DispatchQueue.main.asyncAfter(deadline: .now() + delay + 0.2) {
                withAnimation(.easeInOut(duration: stepDuration * 0.6)) {
                    overallProgress = Double(i + 1) / Double(stepCount)
                }
            }

            // Complete step
            DispatchQueue.main.asyncAfter(deadline: .now() + delay + stepDuration * 0.7) {
                withAnimation(DesignTokens.Animation.springQuick) {
                    state.buildingSteps[i].isComplete = true
                    state.buildingSteps[i].isActive = false
                }
            }
        }

        // All done
        let totalDuration = 0.5 + (Double(stepCount) * stepDuration)
        DispatchQueue.main.asyncAfter(deadline: .now() + totalDuration) {
            HapticManager.shared.success()
            withAnimation(DesignTokens.Animation.springBouncy) {
                isComplete = true
            }
        }
    }
}

// MARK: - Building Step Row

private struct BuildingStepRow: View {
    let step: BuildingStep
    let isActive: Bool
    let isComplete: Bool

    var body: some View {
        HStack(spacing: DesignTokens.Spacing.md) {
            // Status indicator
            ZStack {
                if isComplete {
                    Circle()
                        .fill(DesignTokens.success)
                        .frame(width: 32, height: 32)

                    Image(systemName: "checkmark")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                        .transition(.scale)
                } else if isActive {
                    Circle()
                        .fill(DesignTokens.brandPrimary.opacity(0.1))
                        .frame(width: 32, height: 32)

                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: DesignTokens.brandPrimary))
                        .scaleEffect(0.7)
                } else {
                    Circle()
                        .fill(DesignTokens.backgroundSecondary)
                        .frame(width: 32, height: 32)

                    Text(step.emoji)
                        .font(.system(size: 14))
                }
            }
            .animation(DesignTokens.Animation.springQuick, value: isComplete)
            .animation(DesignTokens.Animation.springQuick, value: isActive)

            // Label
            Text(step.label)
                .font(Typography.body(size: 15))
                .foregroundColor(
                    isComplete ? DesignTokens.foregroundPrimary :
                    isActive ? DesignTokens.foregroundPrimary :
                    DesignTokens.foregroundTertiary
                )
                .fontWeight(isActive ? .semibold : .regular)

            Spacer()

            // Emoji (shown when complete)
            if isComplete {
                Text(step.emoji)
                    .font(.system(size: 18))
                    .transition(.scale.combined(with: .opacity))
            }
        }
        .padding(.vertical, DesignTokens.Spacing.sm)
        .padding(.horizontal, DesignTokens.Spacing.md)
        .background(
            RoundedRectangle(cornerRadius: DesignTokens.Radius.md)
                .fill(isActive ? DesignTokens.backgroundTint : Color.clear)
        )
        .animation(DesignTokens.Animation.springSmooth, value: isActive)
    }
}

#Preview {
    BuildingView()
        .environmentObject(OnboardingState())
}
