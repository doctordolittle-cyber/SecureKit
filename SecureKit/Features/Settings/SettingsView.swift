import SwiftUI

struct SettingsView: View {
    @ObservedObject var settingsVM: SettingsViewModel
    @ObservedObject var authVM: AuthViewModel
    @State private var showChangeMasterPassword = false
    @State private var showExportSheet = false
    @State private var showImportPicker = false
    @State private var showEraseAlert = false
    @State private var eraseStep = 0

    var body: some View {
        ZStack {
            Color("bgPrimary").ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    header
                    securitySection
                    generatorDefaultsSection
                    dataSection
                    appearanceSection
                    aboutSection
                }
                .padding(20)
                .padding(.bottom, 100)
            }
            .scrollContentBackground(.hidden)

            if settingsVM.showStatus, let msg = settingsVM.statusMessage {
                VStack {
                    ToastView(msg)
                        .transition(.move(edge: .top).combined(with: .opacity))
                    Spacer()
                }
                .padding(.top, 8)
                .animation(.spring(response: 0.4, dampingFraction: 0.8), value: settingsVM.showStatus)
                .zIndex(100)
            }
        }
        .sheet(isPresented: $showChangeMasterPassword) {
            ChangeMasterPasswordView(authVM: authVM)
                .sheetBackground(Color("bgSheet"))
        }
        .overlay {
            if showEraseAlert {
                eraseAlertView
            }
        }
        .animation(.spring(), value: showEraseAlert)
    }

    private var header: some View {
        HStack {
            Text("Settings")
                .font(.heading2)
                .foregroundColor(Color("textPrimary"))
            Spacer()
        }
        .padding(.top, 8)
    }

    // MARK: - Security Section
    private var securitySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader("Security")

            settingsCard {
                VStack(spacing: 0) {
                    settingsRow(icon: "lock.rotation", title: "Change Master Password", color: Color("accentBlue")) {
                        showChangeMasterPassword = true
                    }

                    Divider().background(Color("dividerBorder")).padding(.horizontal, 16)

                    settingsToggle(
                        icon: BiometricService.shared.biometricType.iconName,
                        title: "Biometric Authentication",
                        isOn: $settingsVM.settings.biometricEnabled
                    )

                    Divider().background(Color("dividerBorder")).padding(.horizontal, 16)

                    VStack(spacing: 8) {
                        HStack {
                            Image(systemName: "clock.badge.checkmark.fill")
                                .foregroundColor(Color("accentBlue"))
                                .frame(width: 28)
                            Text("Auto-Lock")
                                .font(.bodyRegular)
                                .foregroundColor(Color("textPrimary"))
                            Spacer()
                            Picker("", selection: $settingsVM.settings.autoLockTimeout) {
                                Text("Immediately").tag(TimeInterval(0))
                                Text("1 min").tag(TimeInterval(60))
                                Text("5 min").tag(TimeInterval(300))
                                Text("15 min").tag(TimeInterval(900))
                                Text("Never").tag(TimeInterval(-1))
                            }
                            .pickerStyle(.menu)
                            .tint(Color("accentBlue"))
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    }

                    Divider().background(Color("dividerBorder")).padding(.horizontal, 16)

                    settingsToggle(
                        icon: "exclamationmark.lock.fill",
                        title: "Failed Attempts Lockout",
                        isOn: $settingsVM.settings.failedAttemptsLockout
                    )
                }
            }
        }
    }

    // MARK: - Generator Defaults
    private var generatorDefaultsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader("Generator Defaults")

            settingsCard {
                VStack(spacing: 12) {
                    HStack {
                        Text("Default Length")
                            .font(.bodyRegular)
                            .foregroundColor(Color("textPrimary"))
                        Spacer()
                        Text("\(settingsVM.settings.defaultGeneratorSettings.length)")
                            .font(.codeMedium)
                            .foregroundColor(Color("accentBlue"))
                    }
                    .padding(.horizontal, 16)

                    Slider(
                        value: Binding(
                            get: { Double(settingsVM.settings.defaultGeneratorSettings.length) },
                            set: { settingsVM.settings.defaultGeneratorSettings.length = Int($0) }
                        ),
                        in: 12...32,
                        step: 1
                    )
                    .tint(Color("accentBlue"))
                    .padding(.horizontal, 16)

                    Divider().background(Color("dividerBorder")).padding(.horizontal, 16)

                    settingsToggle(icon: "textformat.abc", title: "Include Uppercase", isOn: $settingsVM.settings.defaultGeneratorSettings.includeUppercase)
                    settingsToggle(icon: "textformat.abc", title: "Include Lowercase", isOn: $settingsVM.settings.defaultGeneratorSettings.includeLowercase)
                    settingsToggle(icon: "number", title: "Include Numbers", isOn: $settingsVM.settings.defaultGeneratorSettings.includeNumbers)
                    settingsToggle(icon: "exclamationmark.2", title: "Include Symbols", isOn: $settingsVM.settings.defaultGeneratorSettings.includeSymbols)
                }
                .padding(.vertical, 4)
            }
        }
    }

    // MARK: - Data Section
    private var dataSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader("Data")

            settingsCard {
                VStack(spacing: 0) {
                    settingsRow(icon: "square.and.arrow.up", title: "Export Vault", color: Color("accentBlue")) {
                        showExportSheet = true
                    }

                    Divider().background(Color("dividerBorder")).padding(.horizontal, 16)

                    settingsRow(icon: "square.and.arrow.down", title: "Import Data", color: Color("accentBlue")) {
                        showImportPicker = true
                    }

                    Divider().background(Color("dividerBorder")).padding(.horizontal, 16)

                    settingsRow(icon: "trash.fill", title: "Erase All Data", color: Color("breached")) {
                        eraseStep = 1
                        showEraseAlert = true
                    }
                }
            }
        }
    }

    // MARK: - Appearance
    private var appearanceSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader("Appearance")

            settingsCard {
                HStack {
                    Image(systemName: "moon.fill")
                        .foregroundColor(Color("accentPurple"))
                        .frame(width: 28)
                    Text("Always Dark")
                        .font(.bodyRegular)
                        .foregroundColor(Color("textPrimary"))
                    Spacer()
                    Text("Forced")
                        .font(.captionRegular)
                        .foregroundColor(Color("textTertiary"))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color("bgTertiary"))
                        .clipShape(Capsule())
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
            }
        }
    }

    // MARK: - About
    private var aboutSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader("About")

            settingsCard {
                VStack(spacing: 0) {
                    HStack {
                        Image(systemName: "info.circle.fill")
                            .foregroundColor(Color("accentBlue"))
                            .frame(width: 28)
                        Text("Version")
                            .font(.bodyRegular)
                            .foregroundColor(Color("textPrimary"))
                        Spacer()
                        Text("\(settingsVM.appVersion) (\(settingsVM.buildNumber))")
                            .font(.codeSmall)
                            .foregroundColor(Color("textTertiary"))
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 14)

                    Divider().background(Color("dividerBorder")).padding(.horizontal, 16)

                    settingsRow(icon: "doc.text.fill", title: "Privacy Policy", color: Color("textSecondary")) { }
                    Divider().background(Color("dividerBorder")).padding(.horizontal, 16)
                    settingsRow(icon: "star.fill", title: "Rate App", color: Color("mediumPassword")) { }
                    Divider().background(Color("dividerBorder")).padding(.horizontal, 16)
                    settingsRow(icon: "square.and.arrow.up.fill", title: "Share App", color: Color("accentBlue")) { }
                }
            }

            Text("All data stored locally on your device.\nZero telemetry. Zero tracking.")
                .font(.smallLabel)
                .foregroundColor(Color("textTertiary"))
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .padding(.top, 8)
        }
    }

    // MARK: - Erase Alert
    private var eraseAlertView: some View {
        CyberAlert(
            title: eraseStep < 3 ? "Erase All Data" : "Final Confirmation",
            message: eraseStep < 3
                ? "This will permanently delete ALL passwords, entries, and settings. This action CANNOT be undone. (\(eraseStep)/3)"
                : "This is your LAST CHANCE. All data will be permanently destroyed.",
            primaryButton: eraseStep < 3 ? "Continue (\(eraseStep)/3)" : "ERASE EVERYTHING",
            secondaryButton: "Cancel",
            destructive: true,
            onPrimary: {
                if eraseStep < 3 {
                    eraseStep += 1
                } else {
                    settingsVM.eraseAllData()
                    showEraseAlert = false
                    eraseStep = 0
                }
            },
            onSecondary: {
                showEraseAlert = false
                eraseStep = 0
            }
        )
        .transition(.opacity)
    }

    // MARK: - Helper Views
    private func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(.heading4)
            .foregroundColor(Color("accentBlue"))
    }

    private func settingsCard<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        VStack(spacing: 0) {
            content()
        }
        .background(Color("bgSecondary"))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color("dividerBorder"), lineWidth: 0.5)
        )
    }

    private func settingsRow(icon: String, title: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                    .frame(width: 28)
                Text(title)
                    .font(.bodyRegular)
                    .foregroundColor(color == Color("breached") ? Color("breached") : Color("textPrimary"))
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color("textTertiary"))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
        }
    }

    private func settingsToggle(icon: String, title: String, isOn: Binding<Bool>) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(Color("accentBlue"))
                .frame(width: 28)
            Text(title)
                .font(.bodyRegular)
                .foregroundColor(Color("textPrimary"))
            Spacer()
            Toggle("", isOn: isOn)
                .tint(Color("accentBlue"))
                .labelsHidden()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
}
