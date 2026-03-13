import SwiftUI

// MARK: - Animated Progress Bar with Shimmer

struct ProgressBar: View {
    let progress: Double
    var height: CGFloat = 6
    var backgroundColor: Color = DesignTokens.border
    var foregroundColor: Color = DesignTokens.brandPrimary

    @State private var shimmerOffset: CGFloat = -1.0

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                // Track
                RoundedRectangle(cornerRadius: height / 2)
                    .fill(backgroundColor)

                // Fill
                RoundedRectangle(cornerRadius: height / 2)
                    .fill(foregroundColor)
                    .frame(width: max(0, geometry.size.width * CGFloat(progress)))
                    .overlay(
                        // Shimmer effect
                        RoundedRectangle(cornerRadius: height / 2)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        .clear,
                                        .white.opacity(0.4),
                                        .clear
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .offset(x: geometry.size.width * shimmerOffset)
                            .clipped()
                    )
                    .clipShape(RoundedRectangle(cornerRadius: height / 2))
                    .animation(.easeInOut(duration: 0.5), value: progress)
            }
        }
        .frame(height: height)
        .onAppear {
            withAnimation(
                .linear(duration: 2.0)
                .repeatForever(autoreverses: false)
            ) {
                shimmerOffset = 2.0
            }
        }
    }
}

// MARK: - Segmented Progress Bar

struct SegmentedProgressBar: View {
    let currentStep: Int
    let totalSteps: Int
    var spacing: CGFloat = 4

    var body: some View {
        HStack(spacing: spacing) {
            ForEach(0..<totalSteps, id: \.self) { index in
                RoundedRectangle(cornerRadius: 2)
                    .fill(index <= currentStep
                        ? DesignTokens.brandPrimary
                        : DesignTokens.border
                    )
                    .frame(height: 4)
                    .animation(
                        .easeInOut(duration: 0.3).delay(Double(index) * 0.05),
                        value: currentStep
                    )
            }
        }
    }
}

#Preview {
    VStack(spacing: 24) {
        ProgressBar(progress: 0.6)
        ProgressBar(progress: 0.3, height: 8, foregroundColor: DesignTokens.success)
        SegmentedProgressBar(currentStep: 2, totalSteps: 5)
    }
    .padding()
}
