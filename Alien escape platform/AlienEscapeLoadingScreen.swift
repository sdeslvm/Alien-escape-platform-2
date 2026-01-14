import SwiftUI

// MARK: - Protocols for enhanced extensibility

protocol ProgressDisplayable {
    var progressPercentage: Int { get }
}

protocol BackgroundProviding {
    associatedtype BackgroundContent: View
    func makeBackground() -> BackgroundContent
}

// MARK: - Enhanced loading structure

struct AlienEscapeLoadingOverlay: View, ProgressDisplayable {
    let progress: Double
    @State private var angle: Double = 0
    @State private var glow: Bool = false
    @State private var pulseScale: CGFloat = 1.0
    @State private var particleOffset: CGFloat = 0
    var progressPercentage: Int { Int(progress * 100) }

    var body: some View {
        GeometryReader { geo in
            ZStack {
                // Enhanced animated gradient background
                RadialGradient(
                    gradient: Gradient(colors: [
                        Color(hex: "#1a1a2e"),
                        Color(hex: "#16213e"),
                        Color(hex: "#0f3460"),
                        Color(hex: "#533483")
                    ]),
                    center: .center,
                    startRadius: geo.size.width * 0.1,
                    endRadius: geo.size.width * 0.8
                )
                .ignoresSafeArea()
                .overlay(
                    AngularGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "#ff6b6b").opacity(0.3),
                            Color(hex: "#4ecdc4").opacity(0.3),
                            Color(hex: "#45b7d1").opacity(0.3),
                            Color(hex: "#96ceb4").opacity(0.3),
                            Color(hex: "#ffeaa7").opacity(0.3)
                        ]),
                        center: .center,
                        angle: .degrees(angle)
                    )
                )
                .animation(.linear(duration: 15).repeatForever(autoreverses: false), value: angle)
                .onAppear { angle = 360 }

                // Floating particles effect
                ForEach(0..<20, id: \.self) { index in
                    Circle()
                        .fill(Color.white.opacity(0.1 + Double(index) * 0.02))
                        .frame(width: CGFloat.random(in: 2...6), height: CGFloat.random(in: 2...6))
                        .position(
                            x: CGFloat.random(in: 0...geo.size.width),
                            y: CGFloat.random(in: 0...geo.size.height) + particleOffset
                        )
                        .animation(
                            .easeInOut(duration: Double.random(in: 3...8))
                            .repeatForever(autoreverses: true)
                            .delay(Double(index) * 0.2),
                            value: particleOffset
                        )
                }
                .onAppear {
                    withAnimation(.easeInOut(duration: 10).repeatForever(autoreverses: true)) {
                        particleOffset = -geo.size.height
                    }
                }

                VStack(spacing: 32) {
                    // Enhanced circular spinner
                    AlienEscapeCircularSpinner(progress: progress)
                        .frame(width: min(geo.size.width, geo.size.height) * 0.28,
                               height: min(geo.size.width, geo.size.height) * 0.28)
                        .shadow(color: Color(hex: "#4ecdc4").opacity(glow ? 0.6 : 0.2), radius: glow ? 30 : 12)
                        .scaleEffect(pulseScale)
                        .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: glow)
                        .animation(.easeInOut(duration: 2).repeatForever(autoreverses: true), value: pulseScale)
                        .onAppear {
                            glow = true
                            withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                                pulseScale = 1.05
                            }
                        }

                    // Enhanced text section
                    VStack(spacing: 12) {
                        Text("ALIEN ESCAPE")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(color: Color(hex: "#4ecdc4").opacity(0.5), radius: 8)
                            .tracking(2)

                        Text("Initializing Mission")
                            .font(.system(size: 18, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.9))
                            .shadow(radius: 2)

                        HStack(spacing: 8) {
                            Text("\(progressPercentage)%")
                                .font(.system(size: 22, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                                .shadow(radius: 2)
                            
                            Text("Complete")
                                .font(.system(size: 16, weight: .regular, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 18)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.black.opacity(0.25))
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color(hex: "#4ecdc4").opacity(0.6),
                                                Color(hex: "#45b7d1").opacity(0.3),
                                                Color.clear
                                            ]),
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        ),
                                        lineWidth: 2
                                    )
                            )
                    )
                    .cornerRadius(16)
                }
            }
        }
    }
}

// MARK: - Background views

struct AlienEscapeBackground: View, BackgroundProviding {
    func makeBackground() -> some View {
        LinearGradient(
            gradient: Gradient(colors: [
                Color(hex: "#0a0e27"),
                Color(hex: "#151932"),
                Color(hex: "#1a1f3a"),
            ]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        ).ignoresSafeArea()
    }

    var body: some View {
        makeBackground()
    }
}

// MARK: - Enhanced Circular Spinner

private struct AlienEscapeCircularSpinner: View {
    let progress: Double
    @State private var rotation: Double = 0
    @State private var pulseGlow: CGFloat = 0.3

    var body: some View {
        ZStack {
            // Outer glow ring
            Circle()
                .stroke(
                    RadialGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "#4ecdc4").opacity(pulseGlow),
                            Color(hex: "#45b7d1").opacity(pulseGlow * 0.5),
                            Color.clear
                        ]),
                        center: .center,
                        startRadius: 40,
                        endRadius: 60
                    ),
                    lineWidth: 2
                )
                .frame(width: 120, height: 120)

            // Background track
            Circle()
                .stroke(Color.white.opacity(0.1), lineWidth: 12)

            // Progress ring with enhanced gradient
            Circle()
                .trim(from: 0, to: max(0.02, min(1.0, progress)))
                .stroke(
                    AngularGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "#4ecdc4"), // teal
                            Color(hex: "#45b7d1"), // blue
                            Color(hex: "#5f27cd"), // purple
                            Color(hex: "#ff6b6b"), // coral
                            Color(hex: "#feca57"), // yellow
                        ]),
                        center: .center,
                        angle: .degrees(rotation)
                    ),
                    style: StrokeStyle(lineWidth: 12, lineCap: .round, lineJoin: .round)
                )
                .rotationEffect(.degrees(-90))
                .shadow(color: Color(hex: "#4ecdc4").opacity(0.6), radius: 15)
                .animation(.easeInOut(duration: 0.3), value: progress)

            // Inner rotating highlight
            Circle()
                .trim(from: 0.0, to: 0.15)
                .stroke(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color.white.opacity(0.9),
                            Color(hex: "#4ecdc4").opacity(0.7),
                            Color.clear
                        ]),
                        startPoint: .leading,
                        endPoint: .trailing
                    ),
                    style: StrokeStyle(lineWidth: 8, lineCap: .round)
                )
                .rotationEffect(.degrees(rotation))
                .rotationEffect(.degrees(-90))
                .blendMode(.screen)

            // Center core
            Circle()
                .fill(
                    RadialGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "#4ecdc4").opacity(0.8),
                            Color(hex: "#45b7d1").opacity(0.4),
                            Color.clear
                        ]),
                        center: .center,
                        startRadius: 0,
                        endRadius: 25
                    )
                )
                .frame(width: 50, height: 50)
                .scaleEffect(1.0 + pulseGlow * 0.2)
        }
        .onAppear {
            withAnimation(.linear(duration: 2).repeatForever(autoreverses: false)) {
                rotation = 360
            }
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                pulseGlow = 0.8
            }
        }
    }
}

// MARK: - Previews

#if canImport(SwiftUI)
import SwiftUI
#endif

// Use availability to keep using modern #Preview API on iOS 17+ and provide a fallback for older versions
@available(iOS 17.0, *)
#Preview("Vertical") {
    AlienEscapeLoadingOverlay(progress: 0.65)
}

@available(iOS 17.0, *)
#Preview("Horizontal", traits: .landscapeRight) {
    AlienEscapeLoadingOverlay(progress: 0.65)
}

// Fallback previews for iOS < 17
struct AlienEscapeLoadingOverlay_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            AlienEscapeLoadingOverlay(progress: 0.65)
                .previewDisplayName("Vertical (Legacy)")

            AlienEscapeLoadingOverlay(progress: 0.65)
                .previewDisplayName("Horizontal (Legacy)")
                .previewLayout(.fixed(width: 812, height: 375)) // Simulate landscape on older previews
        }
    }
}
