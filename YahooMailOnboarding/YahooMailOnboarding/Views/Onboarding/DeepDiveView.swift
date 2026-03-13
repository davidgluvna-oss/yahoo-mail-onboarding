import SwiftUI

// MARK: - Deep Dive — One question per screen with progress

struct DeepDiveView: View {
    @EnvironmentObject var state: OnboardingState

    @State private var selectedOption: String? = nil
    @State private var questionOpacity: Double = 0
    @State private var optionsOpacity: Double = 0
    @State private var isTransitioning = false

    private var currentQuestion: DeepDiveQuestion? {
        guard state.currentQuestionIndex < state.deepDiveQuestions.count else { return nil }
        return state.deepDiveQuestions[state.currentQuestionIndex]
    }

    var body: some View {
        VStack(spacing: 0) {
            // Progress header
            VStack(spacing: DesignTokens.Spacing.sm) {
                SegmentedProgressBar(
                    currentStep: state.currentQuestionIndex,
                    totalSteps: state.totalQuestions
                )
                .padding(.horizontal, DesignTokens.Spacing.lg)

                HStack {
                    if let q = currentQuestion {
                        InlineChip(label: q.category.label, color: q.category.color)
                    }
                    Spacer()
                    Text("\(state.currentQuestionNumber) of \(state.totalQuestions)")
                        .font(Typography.mono(size: 13))
                        .foregroundColor(DesignTokens.foregroundTertiary)
                }
                .padding(.horizontal, DesignTokens.Spacing.lg)
            }
            .padding(.top, DesignTokens.Spacing.md)

            Spacer()
                .frame(height: DesignTokens.Spacing.xxl)

            if let question = currentQuestion {
                // Question content
                VStack(spacing: DesignTokens.Spacing.xxl) {
                    // Emoji + question
                    VStack(spacing: DesignTokens.Spacing.md) {
                        Text(question.emoji)
                            .font(.system(size: 48))

                        Text(question.questionText)
                            .titleStyle(size: 22)
                            .multilineTextAlignment(.center)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .opacity(questionOpacity)
                    .padding(.horizontal, DesignTokens.Spacing.lg)

                    // Options
                    VStack(spacing: DesignTokens.Spacing.sm) {
                        ForEach(Array(question.options.enumerated()), id: \.element) { index, option in
                            OptionRow(
                                text: option,
                                isSelected: selectedOption == option,
                                delay: Double(index) * 0.06
                            ) {
                                withAnimation(DesignTokens.Animation.springQuick) {
                                    selectedOption = option
                                }
                                HapticManager.shared.selectionChanged()
                            }
                            .opacity(optionsOpacity)
                            .offset(y: optionsOpacity == 0 ? 12 : 0)
                            .animation(
                                DesignTokens.Animation.springSmooth.delay(0.15 + Double(index) * 0.06),
                                value: optionsOpacity
                            )
                        }
                    }
                    .padding(.horizontal, DesignTokens.Spacing.lg)
                }
            }

            Spacer()

            // Continue button
            VStack(spacing: DesignTokens.Spacing.sm) {
                GameButton(
                    title: state.hasMoreQuestions ? "Next" : "Continue",
                    icon: "arrow.right",
                    isEnabled: selectedOption != nil
                ) {
                    guard let option = selectedOption else { return }
                    advanceToNext(selectedOption: option)
                }

                if !state.hasMoreQuestions {
                    TextButton(title: "Skip remaining") {
                        state.navigateTo(.streak)
                    }
                }
            }
            .padding(.horizontal, DesignTokens.Spacing.lg)
            .padding(.bottom, DesignTokens.Spacing.lg)
        }
        .background(DesignTokens.backgroundPrimary.ignoresSafeArea())
        .onAppear {
            animateIn()
        }
    }

    // MARK: - Actions

    private func advanceToNext(selectedOption: String) {
        state.answerCurrentQuestion(with: selectedOption)

        if state.hasMoreQuestions {
            // Animate out, then in
            withAnimation(.easeIn(duration: 0.2)) {
                questionOpacity = 0
                optionsOpacity = 0
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                self.selectedOption = nil
                state.advanceQuestion()
                animateIn()
            }
        } else {
            state.navigateTo(.streak)
        }
    }

    private func animateIn() {
        questionOpacity = 0
        optionsOpacity = 0

        withAnimation(.easeOut(duration: 0.4).delay(0.1)) {
            questionOpacity = 1.0
        }
        withAnimation(.easeOut(duration: 0.4).delay(0.15)) {
            optionsOpacity = 1.0
        }
    }
}

// MARK: - Option Row

private struct OptionRow: View {
    let text: String
    let isSelected: Bool
    var delay: Double = 0
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: DesignTokens.Spacing.md) {
                // Radio indicator
                ZStack {
                    Circle()
                        .strokeBorder(
                            isSelected ? DesignTokens.brandPrimary : DesignTokens.border,
                            lineWidth: isSelected ? 2 : 1.5
                        )
                        .frame(width: 22, height: 22)

                    if isSelected {
                        Circle()
                            .fill(DesignTokens.brandPrimary)
                            .frame(width: 12, height: 12)
                            .transition(.scale)
                    }
                }

                Text(text)
                    .font(Typography.body(size: 15))
                    .foregroundColor(DesignTokens.foregroundPrimary)
                    .multilineTextAlignment(.leading)

                Spacer()
            }
            .padding(DesignTokens.Spacing.md)
            .background(
                RoundedRectangle(cornerRadius: DesignTokens.Radius.md)
                    .fill(isSelected ? DesignTokens.backgroundTint : DesignTokens.backgroundPrimary)
            )
            .overlay(
                RoundedRectangle(cornerRadius: DesignTokens.Radius.md)
                    .strokeBorder(
                        isSelected ? DesignTokens.brandPrimary : DesignTokens.border,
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
    let state = OnboardingState()
    state.selectedCategories = [.personal, .finance, .shopping]
    state.generateDeepDiveQuestions()
    return DeepDiveView()
        .environmentObject(state)
}
