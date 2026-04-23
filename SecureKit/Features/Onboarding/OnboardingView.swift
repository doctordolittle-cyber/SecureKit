import SwiftUI

// MARK: - Onboarding Data

struct OnboardingPage {
    let title: String
    let subtitle: String
    let description: String
    let iconName: String
    let accentColor: Color
    let features: [String]
}

private let onboardingPages: [OnboardingPage] = [
    OnboardingPage(
        title: "Military-Grade",
        subtitle: "Security",
        description: "Your most sensitive data is protected by the strongest encryption available.",
        iconName: "lock.shield.fill",
        accentColor: Color("accentBlue"),
        features: [
            "AES-256 encryption",
            "Biometric authentication",
            "Zero-knowledge architecture"
        ]
    ),
    OnboardingPage(
        title: "Your Data,",
        subtitle: "Your Device",
        description: "Everything stays on your iPhone. No exceptions.",
        iconName: "iphone",
        accentColor: Color("accentPurple"),
        features: [
            "100% local storage",
            "No cloud sync or servers",
            "Zero tracking & telemetry"
        ]
    ),
    OnboardingPage(
        title: "Unbreakable",
        subtitle: "Passwords",
        description: "Generate, analyze, and protect your digital identity.",
        iconName: "key.fill",
        accentColor: Color("matrixGreen"),
        features: [
            "Cryptographic random generation",
            "Breach checking via HIBP",
            "Real-time strength analysis"
        ]
    )
]

// MARK: - Onboarding View

struct OnboardingView: View {
    @ObservedObject var authVM: AuthViewModel
    @State private var currentPage = 0
    @State private var animateContent = false
    @State private var particlePhase: CGFloat = 0

    var body: some View {
        ZStack {
            Color("bgPrimary").ignoresSafeArea()

            backgroundParticles

            TabView(selection: $currentPage) {
                ForEach(0..<3, id: \.self) { index in
                    OnboardingPageView(
                        page: onboardingPages[index],
                        index: index,
                        isActive: currentPage == index
                    )
                    .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            VStack {
                skipButton
                Spacer()
                bottomSection
            }
        }
        .onChange(of: currentPage) { _ in
            let impact = UIImpactFeedbackGenerator(style: .light)
            impact.impactOccurred()
        }
    }

    // MARK: - Background

    private var backgroundParticles: some View {
        Canvas { context, size in
            let time = particlePhase
            for i in 0..<30 {
                let seed = Double(i) * 137.508
                let x = (sin(seed + time * 0.3) * 0.5 + 0.5) * size.width
                let y = (cos(seed * 0.7 + time * 0.2) * 0.5 + 0.5) * size.height
                let radius = CGFloat(2 + sin(seed + time) * 1.5)
                let alpha = 0.15 + sin(seed + time * 0.5) * 0.1

                let color = i % 3 == 0
                    ? Color("accentBlue").opacity(alpha)
                    : i % 3 == 1
                        ? Color("accentPurple").opacity(alpha)
                        : Color("matrixGreen").opacity(alpha)

                context.fill(
                    Path(ellipseIn: CGRect(x: x - radius, y: y - radius, width: radius * 2, height: radius * 2)),
                    with: .color(color)
                )
            }
        }
        .onAppear {
            withAnimation(.linear(duration: 20).repeatForever(autoreverses: false)) {
                particlePhase = .pi * 2
            }
        }
    }

    // MARK: - Skip

    private var skipButton: some View {
        HStack {
            Spacer()
            if currentPage < 2 {
                Button {
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                        currentPage = 2
                    }
                } label: {
                    Text("Skip")
                        .font(.bodyMedium)
                        .foregroundColor(Color("textTertiary"))
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                }
                .transition(.opacity)
            }
        }
        .padding(.top, 12)
        .padding(.trailing, 12)
        .animation(.easeInOut, value: currentPage)
    }

    // MARK: - Bottom

    private var bottomSection: some View {
        VStack(spacing: 20) {
            pageIndicator

            if currentPage == 2 {
                CyberButton("Secure My Vault", icon: "lock.shield.fill") {
                    authVM.completeOnboarding()
                }
                .padding(.horizontal, 32)
                .transition(.asymmetric(
                    insertion: .move(edge: .bottom).combined(with: .opacity),
                    removal: .opacity
                ))
            } else {
                CyberButton("Continue") {
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                        currentPage += 1
                    }
                }
                .padding(.horizontal, 32)
                .transition(.opacity)
            }
        }
        .padding(.bottom, 44)
        .animation(.spring(response: 0.5, dampingFraction: 0.8), value: currentPage)
    }

    private var pageIndicator: some View {
        HStack(spacing: 10) {
            ForEach(0..<3, id: \.self) { index in
                Capsule()
                    .fill(index == currentPage
                          ? onboardingPages[index].accentColor
                          : Color("textTertiary").opacity(0.4))
                    .frame(width: index == currentPage ? 28 : 8, height: 8)
                    .shadow(
                        color: index == currentPage
                            ? onboardingPages[index].accentColor.opacity(0.5)
                            : .clear,
                        radius: 4
                    )
                    .animation(.spring(response: 0.4, dampingFraction: 0.7), value: currentPage)
            }
        }
    }
}

// MARK: - Single Page View

private struct OnboardingPageView: View {
    let page: OnboardingPage
    let index: Int
    let isActive: Bool

    @State private var iconScale: CGFloat = 0.3
    @State private var iconOpacity: Double = 0
    @State private var iconRotation: Double = -45
    @State private var titleOffset: CGFloat = 30
    @State private var titleOpacity: Double = 0
    @State private var featuresShown: [Bool] = [false, false, false]
    @State private var ringPulse: CGFloat = 1.0
    @State private var glowIntensity: Double = 0.3

    // Screen 2 specific
    @State private var strikeShown = false
    @State private var serverFade: Double = 1.0
    @State private var phoneSlide: CGFloat = 60

    // Screen 3 specific
    @State private var showRain = false
    @State private var keySpin: Double = 0

    var body: some View {
        VStack(spacing: 0) {
            Spacer().frame(minHeight: 8, maxHeight: 24)

            iconSection
                .frame(height: 180)

            Spacer().frame(height: 20)

            titleSection

            Spacer().frame(height: 10)

            Text(page.description)
                .font(.bodyRegular)
                .foregroundColor(Color("textSecondary"))
                .multilineTextAlignment(.center)
                .lineSpacing(4)
                .padding(.horizontal, 36)
                .opacity(titleOpacity)
                .offset(y: titleOffset * 0.5)

            Spacer().frame(height: 20)

            featuresSection

            Spacer(minLength: 130)
        }
        .onChange(of: isActive) { active in
            if active { runEntrance() } else { resetState() }
        }
        .onAppear {
            if isActive { runEntrance() }
        }
    }

    // MARK: - Icon Section

    @ViewBuilder
    private var iconSection: some View {
        ZStack {
            Circle()
                .stroke(page.accentColor.opacity(0.15), lineWidth: 1.5)
                .frame(width: 160, height: 160)
                .scaleEffect(ringPulse)

            Circle()
                .fill(
                    RadialGradient(
                        colors: [page.accentColor.opacity(glowIntensity), .clear],
                        center: .center,
                        startRadius: 15,
                        endRadius: 80
                    )
                )
                .frame(width: 160, height: 160)

            Circle()
                .fill(page.accentColor.opacity(0.08))
                .frame(width: 120, height: 120)
                .scaleEffect(iconScale)

            switch index {
            case 0:
                screen1Icon
            case 1:
                screen2Icon
            case 2:
                screen3Icon
            default:
                EmptyView()
            }
        }
    }

    private var screen1Icon: some View {
        ZStack {
            Image(systemName: "lock.shield.fill")
                .font(.system(size: 56, weight: .medium))
                .foregroundStyle(
                    LinearGradient(
                        colors: [Color("accentBlue"), Color("accentBlue").opacity(0.6)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .scaleEffect(iconScale)
                .rotationEffect(.degrees(iconRotation))
                .opacity(iconOpacity)
                .shadow(color: Color("accentBlue").opacity(glowIntensity), radius: 16)

            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 18))
                .foregroundColor(Color("matrixGreen"))
                .offset(x: 45, y: -38)
                .scaleEffect(iconScale)
                .opacity(iconOpacity)
        }
    }

    private var screen2Icon: some View {
        ZStack {
            Image(systemName: "server.rack")
                .font(.system(size: 48, weight: .medium))
                .foregroundColor(Color("accentPurple").opacity(serverFade))
                .scaleEffect(iconScale)
                .opacity(iconOpacity)

            if strikeShown {
                Image(systemName: "xmark")
                    .font(.system(size: 64, weight: .heavy))
                    .foregroundColor(Color("breached").opacity(0.7))
                    .transition(.scale(scale: 0.1).combined(with: .opacity))
            }

            Image(systemName: "iphone.gen3")
                .font(.system(size: 36, weight: .medium))
                .foregroundStyle(
                    LinearGradient(
                        colors: [Color("accentPurple"), Color("accentPurple").opacity(0.6)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .offset(y: phoneSlide)
                .opacity(iconOpacity)
                .shadow(color: Color("accentPurple").opacity(glowIntensity), radius: 10)

            Image(systemName: "lock.fill")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(Color("matrixGreen"))
                .offset(y: phoneSlide - 2)
                .opacity(strikeShown ? 1 : 0)
        }
    }

    private var screen3Icon: some View {
        ZStack {
            if showRain {
                MatrixRainView(columnCount: 12)
                    .frame(width: 140, height: 140)
                    .clipShape(Circle())
                    .opacity(0.4)
                    .transition(.opacity)
            }

            Image(systemName: "key.fill")
                .font(.system(size: 50, weight: .medium))
                .foregroundStyle(
                    LinearGradient(
                        colors: [Color("matrixGreen"), Color("matrixGreen").opacity(0.5)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .rotationEffect(.degrees(keySpin))
                .scaleEffect(iconScale)
                .opacity(iconOpacity)
                .shadow(color: Color("matrixGreen").opacity(glowIntensity), radius: 16)

            ForEach(0..<3, id: \.self) { i in
                Circle()
                    .fill(Color("matrixGreen"))
                    .frame(width: 5, height: 5)
                    .offset(x: 50 * cos(keySpin / 57.3 + Double(i) * 2.1),
                            y: 50 * sin(keySpin / 57.3 + Double(i) * 2.1))
                    .opacity(iconOpacity * 0.7)
            }
        }
    }

    // MARK: - Title

    private var titleSection: some View {
        VStack(spacing: 4) {
            Text(page.title)
                .font(.heading2)
                .foregroundColor(Color("textPrimary"))
                .multilineTextAlignment(.center)

            Text(page.subtitle)
                .font(.heading1)
                .foregroundColor(page.accentColor)
                .multilineTextAlignment(.center)
                .shadow(color: page.accentColor.opacity(0.4), radius: 8)
        }
        .opacity(titleOpacity)
        .offset(y: titleOffset)
    }

    // MARK: - Features

    private var featuresSection: some View {
        VStack(spacing: 8) {
            ForEach(Array(page.features.enumerated()), id: \.offset) { idx, feature in
                HStack(spacing: 10) {
                    ZStack {
                        Circle()
                            .fill(page.accentColor.opacity(0.15))
                            .frame(width: 28, height: 28)

                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(page.accentColor)
                    }

                    Text(feature)
                        .font(.bodyRegular)
                        .foregroundColor(Color("textPrimary"))

                    Spacer()
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(Color("bgSecondary").opacity(0.7))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(page.accentColor.opacity(featuresShown[idx] ? 0.2 : 0), lineWidth: 1)
                )
                .opacity(featuresShown[idx] ? 1 : 0)
                .offset(x: featuresShown[idx] ? 0 : 40)
                .padding(.horizontal, 32)
            }
        }
    }

    // MARK: - Animations

    private func runEntrance() {
        // Icon entrance
        withAnimation(.spring(response: 0.7, dampingFraction: 0.6).delay(0.1)) {
            iconScale = 1.0
            iconOpacity = 1.0
            iconRotation = 0
        }

        // Title entrance
        withAnimation(.spring(response: 0.6, dampingFraction: 0.7).delay(0.25)) {
            titleOffset = 0
            titleOpacity = 1.0
        }

        // Features cascade
        for i in 0..<3 {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.7).delay(0.45 + Double(i) * 0.12)) {
                featuresShown[i] = true
            }
        }

        // Pulsing ring
        withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true).delay(0.5)) {
            ringPulse = 1.15
            glowIntensity = 0.5
        }

        // Screen-specific animations
        switch index {
        case 1:
            withAnimation(.easeInOut(duration: 0.6).delay(0.5)) {
                serverFade = 0.3
            }
            withAnimation(.spring(response: 0.5, dampingFraction: 0.5).delay(0.7)) {
                strikeShown = true
            }
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7).delay(0.4)) {
                phoneSlide = 70
            }
        case 2:
            withAnimation(.easeIn(duration: 0.5).delay(0.3)) {
                showRain = true
            }
            withAnimation(.linear(duration: 8).repeatForever(autoreverses: false).delay(0.2)) {
                keySpin = 360
            }
        default:
            break
        }
    }

    private func resetState() {
        iconScale = 0.3
        iconOpacity = 0
        iconRotation = -45
        titleOffset = 30
        titleOpacity = 0
        featuresShown = [false, false, false]
        ringPulse = 1.0
        glowIntensity = 0.3
        strikeShown = false
        serverFade = 1.0
        phoneSlide = 60
        showRain = false
        keySpin = 0
    }
}
