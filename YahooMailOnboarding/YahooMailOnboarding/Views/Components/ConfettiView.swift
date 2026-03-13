import SwiftUI

// MARK: - Confetti Particle System

struct ConfettiView: View {
    @State private var particles: [ConfettiParticle] = []
    @State private var isAnimating = false

    private let colors: [Color] = [
        DesignTokens.brandPrimary,
        DesignTokens.brandLight,
        DesignTokens.streakOrange,
        DesignTokens.success,
        Color(hex: 0xEC4899),
        Color(hex: 0xFBBF24),
        Color(hex: 0x3B82F6),
    ]

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                ForEach(particles) { particle in
                    ConfettiPiece(particle: particle, isAnimating: isAnimating)
                }
            }
            .onAppear {
                generateParticles(in: geometry.size)
                withAnimation(.linear(duration: 4.0)) {
                    isAnimating = true
                }
            }
        }
        .allowsHitTesting(false)
    }

    private func generateParticles(in size: CGSize) {
        particles = (0..<60).map { _ in
            ConfettiParticle(
                startX: CGFloat.random(in: 0...size.width),
                startY: CGFloat.random(in: -100...(-20)),
                endY: size.height + 100,
                color: colors.randomElement() ?? DesignTokens.brandPrimary,
                size: CGFloat.random(in: 6...14),
                shape: ConfettiShape.allCases.randomElement() ?? .rectangle,
                rotation: Double.random(in: 0...360),
                rotationSpeed: Double.random(in: 180...720),
                horizontalDrift: CGFloat.random(in: -80...80),
                delay: Double.random(in: 0...1.5),
                duration: Double.random(in: 2.5...4.0)
            )
        }
    }
}

// MARK: - Confetti Particle Model

struct ConfettiParticle: Identifiable {
    let id = UUID()
    let startX: CGFloat
    let startY: CGFloat
    let endY: CGFloat
    let color: Color
    let size: CGFloat
    let shape: ConfettiShape
    let rotation: Double
    let rotationSpeed: Double
    let horizontalDrift: CGFloat
    let delay: Double
    let duration: Double
}

enum ConfettiShape: CaseIterable {
    case rectangle
    case circle
    case triangle
}

// MARK: - Individual Confetti Piece

struct ConfettiPiece: View {
    let particle: ConfettiParticle
    let isAnimating: Bool

    @State private var currentRotation: Double = 0
    @State private var opacity: Double = 1.0

    var body: some View {
        Group {
            switch particle.shape {
            case .rectangle:
                Rectangle()
                    .fill(particle.color)
                    .frame(width: particle.size, height: particle.size * 0.6)

            case .circle:
                Circle()
                    .fill(particle.color)
                    .frame(width: particle.size * 0.7, height: particle.size * 0.7)

            case .triangle:
                Triangle()
                    .fill(particle.color)
                    .frame(width: particle.size, height: particle.size)
            }
        }
        .rotation3DEffect(
            .degrees(currentRotation),
            axis: (
                x: Double.random(in: 0.3...1),
                y: Double.random(in: 0.3...1),
                z: Double.random(in: 0...0.5)
            )
        )
        .position(
            x: particle.startX + (isAnimating ? particle.horizontalDrift : 0),
            y: isAnimating ? particle.endY : particle.startY
        )
        .opacity(opacity)
        .onAppear {
            withAnimation(
                .linear(duration: particle.duration)
                .delay(particle.delay)
            ) {
                // Position handled by isAnimating
            }
            withAnimation(
                .linear(duration: particle.duration)
                .repeatForever(autoreverses: false)
                .delay(particle.delay)
            ) {
                currentRotation = particle.rotationSpeed
            }
            withAnimation(
                .easeIn(duration: 1.0)
                .delay(particle.delay + particle.duration - 1.0)
            ) {
                opacity = 0
            }
        }
    }
}

// MARK: - Triangle Shape

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

#Preview {
    ZStack {
        Color.white.ignoresSafeArea()
        ConfettiView()
    }
}
