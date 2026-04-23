import Foundation
import Combine
import SwiftUI

enum AuthState: Equatable {
    case onboarding
    case masterPasswordSetup
    case locked
    case unlocked
}

final class AuthViewModel: ObservableObject {
    @Published var authState: AuthState = .onboarding
    @Published var masterPassword: String = ""
    @Published var confirmPassword: String = ""
    @Published var unlockPassword: String = ""
    @Published var passwordStrength: PasswordStrength = .weak
    @Published var passwordScore: Int = 0
    @Published var passwordsMatch: Bool = true
    @Published var showBiometricSetup: Bool = false
    @Published var biometricEnabled: Bool = false
    @Published var failedAttempts: Int = 0
    @Published var isLockedOut: Bool = false
    @Published var lockoutTimeRemaining: Int = 0
    @Published var errorMessage: String?
    @Published var setupStep: Int = 1

    // Password requirements
    @Published var hasMinLength: Bool = false
    @Published var hasUppercase: Bool = false
    @Published var hasLowercase: Bool = false
    @Published var hasNumbers: Bool = false
    @Published var hasSpecialChars: Bool = false

    private var cancellables = Set<AnyCancellable>()
    private var lockoutTimer: AnyCancellable?
    private let keychain: KeychainService
    private let crypto: CryptoService
    private let biometric: BiometricService
    private let masterPasswordKey = "master_password_hash"
    private let biometricKey = "biometric_enabled"
    private let onboardingKey = "has_completed_onboarding"
    private let vaultCreatedKey = "vault_created"

    init(
        keychain: KeychainService = .shared,
        crypto: CryptoService = .shared,
        biometric: BiometricService = .shared
    ) {
        self.keychain = keychain
        self.crypto = crypto
        self.biometric = biometric
        setupBindings()
        determineInitialState()
    }

    private func setupBindings() {
        $masterPassword
            .dropFirst()
            .sink { [weak self] password in
                self?.validatePassword(password)
            }
            .store(in: &cancellables)

        $confirmPassword
            .combineLatest($masterPassword)
            .dropFirst()
            .sink { [weak self] confirm, master in
                self?.passwordsMatch = confirm.isEmpty || confirm == master
            }
            .store(in: &cancellables)
    }

    private func validatePassword(_ password: String) {
        hasMinLength = password.count >= 12
        hasUppercase = password.rangeOfCharacter(from: .uppercaseLetters) != nil
        hasLowercase = password.rangeOfCharacter(from: .lowercaseLetters) != nil
        hasNumbers = password.rangeOfCharacter(from: .decimalDigits) != nil
        hasSpecialChars = password.rangeOfCharacter(from: CharacterSet(charactersIn: "!@#$%^&*()-_=+[]{}|;:',.<>?/`~")) != nil

        let result = PasswordStrength.calculate(from: password)
        passwordStrength = result.strength
        passwordScore = result.score
    }

    private func determineInitialState() {
        let hasCompletedOnboarding = UserDefaults.standard.bool(forKey: onboardingKey)
        let hasVault = keychain.loadString(for: masterPasswordKey) != nil

        if !hasCompletedOnboarding {
            authState = .onboarding
        } else if !hasVault {
            authState = .masterPasswordSetup
        } else {
            authState = .locked
            biometricEnabled = UserDefaults.standard.bool(forKey: biometricKey)
        }
    }

    func completeOnboarding() {
        UserDefaults.standard.set(true, forKey: onboardingKey)
        authState = .masterPasswordSetup
    }

    func createMasterPassword() {
        guard masterPassword == confirmPassword else {
            passwordsMatch = false
            return
        }

        let hash = crypto.hashSHA256(masterPassword)
        keychain.saveString(hash, for: masterPasswordKey)
        UserDefaults.standard.set(true, forKey: vaultCreatedKey)
        setupStep = 3
        showBiometricSetup = true
    }

    func enableBiometric() {
        biometric.authenticate()
            .sink { [weak self] success in
                if success {
                    self?.biometricEnabled = true
                    UserDefaults.standard.set(true, forKey: self?.biometricKey ?? "")
                }
                self?.finishSetup()
            }
            .store(in: &cancellables)
    }

    func skipBiometric() {
        biometricEnabled = false
        UserDefaults.standard.set(false, forKey: biometricKey)
        finishSetup()
    }

    private func finishSetup() {
        masterPassword = ""
        confirmPassword = ""
        authState = .unlocked
    }

    func unlock() {
        guard !isLockedOut else { return }

        let hash = crypto.hashSHA256(unlockPassword)
        let storedHash = keychain.loadString(for: masterPasswordKey)

        if hash == storedHash {
            failedAttempts = 0
            unlockPassword = ""
            errorMessage = nil
            authState = .unlocked
        } else {
            failedAttempts += 1
            errorMessage = "Incorrect password"

            let lockoutEnabled = UserDefaults.standard.bool(forKey: "failedAttemptsLockout")
            if failedAttempts >= 5 && lockoutEnabled {
                startLockout()
            }
        }
    }

    func unlockWithBiometrics() {
        guard biometricEnabled else { return }

        biometric.authenticate()
            .sink { [weak self] success in
                if success {
                    self?.failedAttempts = 0
                    self?.unlockPassword = ""
                    self?.errorMessage = nil
                    self?.authState = .unlocked
                }
            }
            .store(in: &cancellables)
    }

    func lock() {
        authState = .locked
        unlockPassword = ""
        errorMessage = nil
    }

    private func startLockout() {
        isLockedOut = true
        lockoutTimeRemaining = 30
        errorMessage = nil

        lockoutTimer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self else { return }
                self.lockoutTimeRemaining -= 1
                if self.lockoutTimeRemaining <= 0 {
                    self.isLockedOut = false
                    self.failedAttempts = 0
                    self.lockoutTimer?.cancel()
                }
            }
    }

    func changeMasterPassword(current: String, new: String) -> Bool {
        let currentHash = crypto.hashSHA256(current)
        let storedHash = keychain.loadString(for: masterPasswordKey)

        guard currentHash == storedHash else { return false }

        let newHash = crypto.hashSHA256(new)
        return keychain.saveString(newHash, for: masterPasswordKey)
    }
}
