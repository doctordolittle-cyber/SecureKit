import SwiftUI

struct GeneratorView: View {
    @ObservedObject var generatorVM: GeneratorViewModel
    @State private var isLiveActivityRunning = false
    @State private var showHistory = false
    @State private var passwordOpacity: Double = 1.0

    var body: some View {
        ZStack {
            Color("bgPrimary").ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    header
                    passwordDisplay
                    controls
                    generateButton
                    strengthSection
                    historySection
                }
                .padding(20)
                .padding(.bottom, 100)
            }
            .scrollContentBackground(.hidden)

            if generatorVM.showCopiedToast {
                VStack {
                    ToastView("Password Copied")
                        .transition(.move(edge: .top).combined(with: .opacity))
                    Spacer()
                }
                .padding(.top, 8)
                .animation(.spring(response: 0.4, dampingFraction: 0.8), value: generatorVM.showCopiedToast)
                .zIndex(100)
            }
        }
    }

    private var header: some View {
        HStack {
            Text("Generator")
                .font(.heading2)
                .foregroundColor(Color("textPrimary"))
            Spacer()
        }
        .padding(.top, 8)
    }

    private var passwordDisplay: some View {
        CyberCard(accentColor: Color("accentBlue"), hasGlow: true) {
            VStack(spacing: 16) {
                Text(generatorVM.generatedPassword)
                    .font(.codeLarge)
                    .foregroundColor(Color("textPrimary"))
                    .multilineTextAlignment(.center)
                    .lineLimit(3)
                    .minimumScaleFactor(0.5)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .opacity(passwordOpacity)
                    .animation(.easeInOut(duration: 0.15), value: passwordOpacity)

                CyberButton("Copy Password", icon: "doc.on.doc", style: .outlined) {
                    generatorVM.copyPassword()
                    let feedback = UINotificationFeedbackGenerator()
                    feedback.notificationOccurred(.success)
                }
            }
        }
    }

    private var controls: some View {
        VStack(spacing: 18) {
            if !generatorVM.settings.isPassphrase {
                lengthSlider
            }

            VStack(spacing: 12) {
                if generatorVM.settings.isPassphrase {
                    passphraseControls
                } else {
                    toggleRow("Uppercase (A-Z)", isOn: $generatorVM.settings.includeUppercase)
                    toggleRow("Lowercase (a-z)", isOn: $generatorVM.settings.includeLowercase)
                    toggleRow("Numbers (0-9)", isOn: $generatorVM.settings.includeNumbers)
                    toggleRow("Symbols (!@#$%^&*)", isOn: $generatorVM.settings.includeSymbols)
                    toggleRow("Exclude Ambiguous", isOn: $generatorVM.settings.excludeAmbiguous)
                }

                Divider().background(Color("dividerBorder"))

                toggleRow("Use Passphrase", isOn: $generatorVM.settings.isPassphrase)
            }
            .padding(16)
            .background(Color("bgSecondary"))
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }

    private var lengthSlider: some View {
        VStack(spacing: 8) {
            HStack {
                Text("Length")
                    .font(.bodyMedium)
                    .foregroundColor(Color("textPrimary"))
                Spacer()
                Text("\(generatorVM.settings.length)")
                    .font(.codeMedium)
                    .foregroundColor(Color("accentBlue"))
                    .frame(width: 44, alignment: .trailing)
            }

            Slider(
                value: Binding(
                    get: { Double(generatorVM.settings.length) },
                    set: { generatorVM.settings.length = Int($0) }
                ),
                in: 8...64,
                step: 1
            )
            .tint(Color("accentBlue"))

            HStack {
                Text("8")
                    .font(.smallLabel)
                    .foregroundColor(Color("textTertiary"))
                Spacer()
                Text("64")
                    .font(.smallLabel)
                    .foregroundColor(Color("textTertiary"))
            }
        }
        .padding(16)
        .background(Color("bgSecondary"))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var passphraseControls: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Word Count")
                    .font(.bodyMedium)
                    .foregroundColor(Color("textPrimary"))
                Spacer()
                Picker("", selection: Binding(
                    get: { generatorVM.settings.passphraseWordCount ?? 4 },
                    set: { generatorVM.settings.passphraseWordCount = $0 }
                )) {
                    ForEach(4...8, id: \.self) { count in
                        Text("\(count)").tag(count)
                    }
                }
                .pickerStyle(.segmented)
                .frame(width: 200)
            }

            HStack {
                Text("Separator")
                    .font(.bodyMedium)
                    .foregroundColor(Color("textPrimary"))
                Spacer()
                Picker("", selection: Binding(
                    get: { generatorVM.settings.passphraseSeparator ?? "-" },
                    set: { generatorVM.settings.passphraseSeparator = $0 }
                )) {
                    Text("Hyphen (-)").tag("-")
                    Text("Space").tag(" ")
                    Text("Dot (.)").tag(".")
                }
                .pickerStyle(.menu)
                .tint(Color("accentBlue"))
            }
        }
    }

    private func toggleRow(_ title: String, isOn: Binding<Bool>) -> some View {
        HStack {
            Text(title)
                .font(.bodyRegular)
                .foregroundColor(Color("textPrimary"))
            Spacer()
            Toggle("", isOn: isOn)
                .tint(Color("accentBlue"))
                .labelsHidden()
        }
    }

    private var generateButton: some View {
        CyberButton("Generate New", icon: "arrow.triangle.2.circlepath") {
            withAnimation(.easeInOut(duration: 0.15)) {
                passwordOpacity = 0
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                generatorVM.generateNewPassword()
                let feedback = UIImpactFeedbackGenerator(style: .medium)
                feedback.impactOccurred()
                withAnimation(.easeInOut(duration: 0.15)) {
                    passwordOpacity = 1
                }
            }
        }
    }

    private var strengthSection: some View {
        VStack(spacing: 12) {
            PasswordStrengthBar(strength: generatorVM.passwordStrength)

            if #available(iOS 16.2, *) {
                CyberButton(
                    isLiveActivityRunning ? "Stop Live Activity" : "Start Live Activity",
                    icon: isLiveActivityRunning ? "stop.circle.fill" : "livephoto",
                    style: isLiveActivityRunning ? .destructive : .outlined
                ) {
                    let manager = LiveActivityManager.shared
                    if manager.isActivityRunning {
                        manager.stopActivity()
                        isLiveActivityRunning = false
                    } else {
                        manager.startActivity(
                            password: generatorVM.generatedPassword,
                            strength: generatorVM.passwordStrength,
                            length: generatorVM.settings.length
                        )
                        isLiveActivityRunning = true
                    }
                }
            }
        }
    }

    private var historySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            if !generatorVM.history.isEmpty {
                CyberCard {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Recently Generated")
                            .font(.heading4)
                            .foregroundColor(Color("textPrimary"))

                        ForEach(generatorVM.history.prefix(10)) { item in
                            historyRow(item)
                        }
                    }
                }
            }
        }
    }

    private func historyRow(_ item: GeneratorHistory) -> some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(item.password)
                    .font(.codeSmall)
                    .foregroundColor(Color("textPrimary"))
                    .lineLimit(1)

                Text(item.generatedAt, style: .relative)
                    .font(.smallLabel)
                    .foregroundColor(Color("textTertiary"))
            }

            Spacer()

            Button {
                generatorVM.copyHistoryItem(item)
            } label: {
                Image(systemName: "doc.on.doc")
                    .font(.system(size: 14))
                    .foregroundColor(Color("accentBlue"))
            }
        }
        .padding(.vertical, 4)
    }
}
