import SwiftUI

struct MasterPasswordSetupView: View {
    @ObservedObject var authVM: AuthViewModel

    var body: some View {
        ZStack {
            Color("bgSheet").ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    stepIndicator

                    Group {
                        switch authVM.setupStep {
                        case 1: createPasswordStep
                        case 2: confirmPasswordStep
                        case 3: biometricStep
                        default: EmptyView()
                        }
                    }
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .move(edge: .leading).combined(with: .opacity)
                    ))
                }
                .padding(24)
                .padding(.top, 20)
            }
            .scrollContentBackground(.hidden)
        }
        .interactiveDismissDisabled()
        .animation(.spring(response: 0.5, dampingFraction: 0.8), value: authVM.setupStep)
    }

    private var stepIndicator: some View {
        HStack(spacing: 12) {
            ForEach(1...3, id: \.self) { step in
                HStack(spacing: 6) {
                    Circle()
                        .fill(step <= authVM.setupStep ? Color("accentBlue") : Color("bgTertiary"))
                        .frame(width: 28, height: 28)
                        .overlay(
                            Text("\(step)")
                                .font(.smallLabel)
                                .fontWeight(.bold)
                                .foregroundColor(step <= authVM.setupStep ? Color("textOnBlue") : Color("textTertiary"))
                        )

                    if step < 3 {
                        Rectangle()
                            .fill(step < authVM.setupStep ? Color("accentBlue") : Color("bgTertiary"))
                            .frame(height: 2)
                    }
                }
            }
        }
        .padding(.horizontal, 20)
    }

    private var createPasswordStep: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Create Master Password")
                    .font(.heading2)
                    .foregroundColor(Color("accentBlue"))

                Text("This is the ONLY password you'll need to remember. Choose wisely.")
                    .font(.bodyRegular)
                    .foregroundColor(Color("textSecondary"))
                    .lineSpacing(3)
            }

            CyberTextField(
                placeholder: "Enter master password",
                text: $authVM.masterPassword,
                isSecure: true,
                font: .custom("JetBrainsMono-Regular", size: 20)
            )

            PasswordStrengthBar(strength: authVM.passwordStrength)

            requirementsChecklist

            CyberButton("Continue", icon: "arrow.right") {
                withAnimation { authVM.setupStep = 2 }
            }
            .disabled(!isStep1Valid)
            .opacity(isStep1Valid ? 1.0 : 0.5)
        }
    }

    private var confirmPasswordStep: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Confirm Password")
                    .font(.heading2)
                    .foregroundColor(Color("accentBlue"))

                Text("Re-enter your master password to confirm.")
                    .font(.bodyRegular)
                    .foregroundColor(Color("textSecondary"))
            }

            CyberTextField(
                placeholder: "Confirm master password",
                text: $authVM.confirmPassword,
                isSecure: true,
                font: .custom("JetBrainsMono-Regular", size: 20)
            )

            if !authVM.passwordsMatch && !authVM.confirmPassword.isEmpty {
                HStack(spacing: 6) {
                    Image(systemName: "exclamationmark.circle.fill")
                    Text("Passwords do not match")
                }
                .font(.captionRegular)
                .foregroundColor(Color("breached"))
            }

            HStack(spacing: 12) {
                CyberButton("Back", icon: "arrow.left", style: .outlined) {
                    withAnimation { authVM.setupStep = 1 }
                }

                CyberButton("Create Vault", icon: "lock.shield.fill") {
                    authVM.createMasterPassword()
                }
                .disabled(!isStep2Valid)
                .opacity(isStep2Valid ? 1.0 : 0.5)
            }
        }
    }

    private var biometricStep: some View {
        VStack(spacing: 24) {
            Spacer().frame(height: 40)

            Image(systemName: BiometricService.shared.biometricType.iconName)
                .font(.system(size: 80, weight: .light))
                .foregroundColor(Color("accentBlue"))
                .pulseEffect()

            VStack(spacing: 10) {
                Text("Enable \(BiometricService.shared.biometricType.displayName)?")
                    .font(.heading3)
                    .foregroundColor(Color("textPrimary"))

                Text("Unlock your vault faster with biometrics.")
                    .font(.bodyRegular)
                    .foregroundColor(Color("textSecondary"))
                    .multilineTextAlignment(.center)
            }

            VStack(spacing: 12) {
                CyberButton("Enable", icon: BiometricService.shared.biometricType.iconName) {
                    authVM.enableBiometric()
                }

                CyberButton("Skip", style: .outlined) {
                    authVM.skipBiometric()
                }
            }
        }
    }

    private var requirementsChecklist: some View {
        VStack(alignment: .leading, spacing: 8) {
            requirementRow("At least 12 characters", met: authVM.hasMinLength)
            requirementRow("Uppercase & lowercase", met: authVM.hasUppercase && authVM.hasLowercase)
            requirementRow("Numbers", met: authVM.hasNumbers)
            requirementRow("Special symbols", met: authVM.hasSpecialChars)
        }
    }

    private func requirementRow(_ text: String, met: Bool) -> some View {
        HStack(spacing: 8) {
            Image(systemName: met ? "checkmark.circle.fill" : "circle")
                .font(.system(size: 14))
                .foregroundColor(met ? Color("matrixGreen") : Color("textTertiary"))

            Text(text)
                .font(.captionRegular)
                .foregroundColor(met ? Color("textSecondary") : Color("textTertiary"))
        }
    }

    private var isStep1Valid: Bool {
        authVM.hasMinLength && authVM.hasUppercase && authVM.hasLowercase &&
        authVM.hasNumbers && authVM.hasSpecialChars
    }

    private var isStep2Valid: Bool {
        !authVM.confirmPassword.isEmpty && authVM.masterPassword == authVM.confirmPassword
    }
}
