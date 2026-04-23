import Foundation
import Combine
import SwiftUI

final class GeneratorViewModel: ObservableObject {
    @Published var generatedPassword: String = ""
    @Published var settings: GeneratorSettings
    @Published var passwordStrength: PasswordStrength = .strong
    @Published var passwordScore: Int = 0
    @Published var history: [GeneratorHistory] = []
    @Published var showCopiedToast: Bool = false

    private var cancellables = Set<AnyCancellable>()
    private let generator: PasswordGeneratorService
    private let historyKey = "generator_history"

    init(generator: PasswordGeneratorService = .shared) {
        self.generator = generator
        if let data = UserDefaults.standard.data(forKey: "default_generator_settings"),
           let saved = try? JSONDecoder().decode(GeneratorSettings.self, from: data) {
            self.settings = saved
        } else {
            self.settings = .default
        }
        loadHistory()
        setupBindings()
        generateNewPassword()
    }

    private func setupBindings() {
        $settings
            .dropFirst()
            .debounce(for: .milliseconds(100), scheduler: DispatchQueue.main)
            .sink { [weak self] settings in
                self?.generateNewPassword()
                if let data = try? JSONEncoder().encode(settings) {
                    UserDefaults.standard.set(data, forKey: "default_generator_settings")
                }
            }
            .store(in: &cancellables)
    }

    func generateNewPassword() {
        generatedPassword = generator.generate(with: settings)
        let result = PasswordStrength.calculate(from: generatedPassword)
        passwordStrength = result.strength
        passwordScore = result.score

        let historyItem = GeneratorHistory(
            password: generatedPassword,
            length: settings.isPassphrase
                ? (settings.passphraseWordCount ?? 4)
                : settings.length,
            settings: settings
        )
        history.insert(historyItem, at: 0)
        if history.count > 10 {
            history = Array(history.prefix(10))
        }
        saveHistory()

        if #available(iOS 16.2, *) {
            let manager = LiveActivityManager.shared
            if manager.isActivityRunning {
                manager.updateActivity(
                    password: generatedPassword,
                    strength: passwordStrength,
                    length: settings.length
                )
            }
        }
    }

    func copyPassword() {
        UIPasteboard.general.string = generatedPassword
        showCopiedToast = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            self?.showCopiedToast = false
        }
    }

    func copyHistoryItem(_ item: GeneratorHistory) {
        UIPasteboard.general.string = item.password
        showCopiedToast = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            self?.showCopiedToast = false
        }
    }

    func deleteHistoryItem(_ item: GeneratorHistory) {
        history.removeAll { $0.id == item.id }
        saveHistory()
    }

    private func saveHistory() {
        if let data = try? JSONEncoder().encode(history) {
            UserDefaults.standard.set(data, forKey: historyKey)
        }
    }

    private func loadHistory() {
        if let data = UserDefaults.standard.data(forKey: historyKey),
           let saved = try? JSONDecoder().decode([GeneratorHistory].self, from: data) {
            history = saved
        }
    }
}
