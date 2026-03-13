import SwiftUI

// MARK: - Categories Selection Screen

struct CategoriesView: View {
    @EnvironmentObject var state: OnboardingState
    @Namespace private var animation

    @State private var headerOpacity: Double = 0
    @State private var gridOpacity: Double = 0

    private let columns = [
        GridItem(.flexible(), spacing: DesignTokens.Spacing.sm),
        GridItem(.flexible(), spacing: DesignTokens.Spacing.sm)
    ]

    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(spacing: DesignTokens.Spacing.xs) {
                Text("What matters to you?")
                    .titleStyle(size: 26)
                    .multilineTextAlignment(.center)

                Text("Pick the categories you care about most.\nWe'll organize your inbox around them.")
                    .bodyStyle(color: DesignTokens.foregroundSecondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(2)
            }
            .padding(.top, DesignTokens.Spacing.lg)
            .padding(.horizontal, DesignTokens.Spacing.lg)
            .opacity(headerOpacity)

            // Selection count badge
            if !state.selectedCategories.isEmpty {
                HStack(spacing: DesignTokens.Spacing.xxs) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(DesignTokens.brandPrimary)
                    Text("\(state.selectedCategories.count) selected")
                        .font(Typography.semibold(size: 14))
                        .foregroundColor(DesignTokens.brandPrimary)
                }
                .padding(.horizontal, DesignTokens.Spacing.md)
                .padding(.vertical, DesignTokens.Spacing.xs)
                .background(
                    Capsule()
                        .fill(DesignTokens.backgroundTint)
                )
                .padding(.top, DesignTokens.Spacing.md)
                .transition(.scale.combined(with: .opacity))
                .animation(DesignTokens.Animation.springQuick, value: state.selectedCategories.count)
            }

            // Category grid
            ScrollView(showsIndicators: false) {
                LazyVGrid(columns: columns, spacing: DesignTokens.Spacing.sm) {
                    ForEach(EmailCategory.allCases) { category in
                        CategoryCard(
                            category: category,
                            isSelected: state.isCategorySelected(category)
                        ) {
                            withAnimation(DesignTokens.Animation.springQuick) {
                                state.toggleCategory(category)
                            }
                        }
                    }
                }
                .padding(.horizontal, DesignTokens.Spacing.lg)
                .padding(.top, DesignTokens.Spacing.lg)
                .padding(.bottom, DesignTokens.Spacing.xl)
            }
            .opacity(gridOpacity)

            // CTA
            VStack(spacing: DesignTokens.Spacing.sm) {
                GameButton(
                    title: "Continue",
                    icon: "arrow.right",
                    isEnabled: state.selectedCategories.count >= 2
                ) {
                    state.generateDeepDiveQuestions()
                    state.navigateTo(.deepDive)
                }

                if state.selectedCategories.count < 2 {
                    Text("Select at least 2 categories")
                        .captionStyle()
                        .transition(.opacity)
                }
            }
            .padding(.horizontal, DesignTokens.Spacing.lg)
            .padding(.bottom, DesignTokens.Spacing.lg)
            .animation(DesignTokens.Animation.springQuick, value: state.selectedCategories.count)
        }
        .background(DesignTokens.backgroundPrimary.ignoresSafeArea())
        .onAppear {
            withAnimation(.easeOut(duration: 0.4).delay(0.1)) {
                headerOpacity = 1.0
            }
            withAnimation(.easeOut(duration: 0.5).delay(0.25)) {
                gridOpacity = 1.0
            }
        }
    }
}

#Preview {
    CategoriesView()
        .environmentObject(OnboardingState())
}
