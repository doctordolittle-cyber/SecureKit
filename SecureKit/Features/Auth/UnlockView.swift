import SwiftUI

struct UnlockView: View {
    @ObservedObject var authVM: AuthViewModel
    @State private var lockScale: CGFloat = 0.8
    @State private var lockOpacity: Double = 0

    var body: some View {
        ZStack {
            Color("bgPrimary").ignoresSafeArea()

            VStack(spacing: 32) {
                Spacer()

                lockIcon

                VStack(spacing: 8) {
                    Text("Unlock Vault")
                        .font(.heading1)
                        .foregroundColor(Color("textPrimary"))

                    Text("Enter your master password or use biometrics")
                        .font(.bodyRegular)
                        .foregroundColor(Color("textSecondary"))
                }

                if authVM.isLockedOut {
                    lockoutView
                } else {
                    VStack(spacing: 16) {
                        CyberTextField(
                            placeholder: "Master password",
                            text: $authVM.unlockPassword,
                            isSecure: true,
                            font: .custom("JetBrainsMono-Regular", size: 20)
                        )
                        .padding(.horizontal, 32)

                        if let error = authVM.errorMessage {
                            Text(error)
                                .font(.captionRegular)
                                .foregroundColor(Color("breached"))
                                .transition(.opacity)
                        }

                        CyberButton("Unlock", icon: "lock.open.fill") {
                            authVM.unlock()
                        }
                        .padding(.horizontal, 32)

                        if authVM.biometricEnabled {
                            Button {
                                authVM.unlockWithBiometrics()
                            } label: {
                                HStack(spacing: 8) {
                                    Image(systemName: BiometricService.shared.biometricType.iconName)
                                    Text("Use \(BiometricService.shared.biometricType.displayName)")
                                }
                                .font(.bodySemiBold)
                                .foregroundColor(Color("accentBlue"))
                            }
                        }
                    }
                }

                Spacer()
                Spacer()
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6)) {
                lockScale = 1.0
                lockOpacity = 1.0
            }
            if authVM.biometricEnabled {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    authVM.unlockWithBiometrics()
                }
            }
        }
        .animation(.spring(), value: authVM.errorMessage)
        .animation(.spring(), value: authVM.isLockedOut)
    }

    private var lockIcon: some View {
        ZStack {
            Circle()
                .fill(Color("accentBlue").opacity(0.08))
                .frame(width: 140, height: 140)

            Image(systemName: "lock.fill")
                .font(.system(size: 60, weight: .medium))
                .foregroundColor(Color("accentBlue"))
                .scaleEffect(lockScale)
                .opacity(lockOpacity)
                .glowEffect(color: Color("accentBlue"), radius: 20)
        }
    }

    private var lockoutView: some View {
        VStack(spacing: 12) {
            Image(systemName: "clock.badge.exclamationmark.fill")
                .font(.system(size: 40))
                .foregroundColor(Color("breached"))

            Text("Too many failed attempts")
                .font(.bodySemiBold)
                .foregroundColor(Color("breached"))

            Text("\(authVM.lockoutTimeRemaining)")
                .font(.codeLarge)
                .foregroundColor(Color("breached"))
                .monospacedDigit()

            Text("seconds remaining")
                .font(.captionRegular)
                .foregroundColor(Color("textSecondary"))
        }
        .padding(24)
        .background(Color("bgSecondary"))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal, 32)
    }
}
