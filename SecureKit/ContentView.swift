import SwiftUI

struct ContentView: View {
    @StateObject private var authVM = AuthViewModel()
    @StateObject private var vaultVM = VaultViewModel()
    @StateObject private var generatorVM = GeneratorViewModel()
    @StateObject private var securityVM = SecurityViewModel()
    @StateObject private var settingsVM = SettingsViewModel()
    @State private var selectedTab: TabItem = .vault

    var body: some View {
        Group {
            switch authVM.authState {
            case .onboarding:
                OnboardingView(authVM: authVM)
                    .transition(.opacity)

            case .masterPasswordSetup:
                MasterPasswordSetupView(authVM: authVM)
                    .transition(.opacity)

            case .locked:
                UnlockView(authVM: authVM)
                    .transition(.opacity)

            case .unlocked:
                mainContent
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.4), value: authVM.authState == .unlocked)
        .preferredColorScheme(.dark)
    }

    private var mainContent: some View {
        VStack(spacing: 0) {
            NavigationStack {
                Group {
                    switch selectedTab {
                    case .vault:
                        VaultListView(vaultVM: vaultVM, authVM: authVM)
                    case .generator:
                        GeneratorView(generatorVM: generatorVM)
                    case .threats:
                        ThreatsListView()
                    case .security:
                        SecurityView(securityVM: securityVM, vaultVM: vaultVM)
                    case .settings:
                        SettingsView(settingsVM: settingsVM, authVM: authVM)
                    }
                }
                .toolbarBackground(Color("bgPrimary"), for: .navigationBar)
            }

            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(.keyboard)
    }
}
