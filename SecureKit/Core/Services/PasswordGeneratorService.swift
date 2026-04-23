import Foundation

protocol PasswordGeneratorServiceProtocol {
    func generate(with settings: GeneratorSettings) -> String
}

final class PasswordGeneratorService: PasswordGeneratorServiceProtocol {
    static let shared = PasswordGeneratorService()
    
    private let effWordlist: [String]

    private init() {
        if let url = Bundle.main.url(forResource: "EFFWordlist", withExtension: "json"),
           let data = try? Data(contentsOf: url),
           let words = try? JSONDecoder().decode([String].self, from: data) {
            effWordlist = words
        } else {
            effWordlist = [
                "correct", "horse", "battery", "staple", "quantum", "cipher",
                "matrix", "shield", "vault", "fortress", "crypto", "phantom",
                "nebula", "prism", "aurora", "vertex", "zenith", "apex",
                "binary", "delta", "echo", "gamma", "omega", "sigma",
                "falcon", "hawk", "iron", "jade", "krypton", "lunar",
                "nova", "onyx", "pulse", "quasar", "raven", "storm",
                "titan", "ultra", "viper", "wolf", "xenon", "zephyr",
                "amber", "blaze", "crest", "drift", "ember", "flare",
                "ghost", "hydra", "ivory", "joker", "knight", "laser",
                "magnet", "ninja", "orbit", "pixel", "quest", "radar",
                "spark", "thorn", "umbra", "vector", "wraith", "xray"
            ]
        }
    }

    func generate(with settings: GeneratorSettings) -> String {
        if settings.isPassphrase {
            return generatePassphrase(with: settings)
        }
        return generatePassword(with: settings)
    }

    private func generatePassword(with settings: GeneratorSettings) -> String {
        var charset = ""
        var uppercase = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
        var lowercase = "abcdefghijklmnopqrstuvwxyz"
        var numbers = "0123456789"
        let symbols = "!@#$%^&*()-_=+[]{}|;:,.<>?"

        if settings.excludeAmbiguous {
            uppercase = uppercase.replacingOccurrences(of: "O", with: "")
                .replacingOccurrences(of: "I", with: "")
            lowercase = lowercase.replacingOccurrences(of: "l", with: "")
            numbers = numbers.replacingOccurrences(of: "0", with: "")
                .replacingOccurrences(of: "1", with: "")
        }

        if settings.includeUppercase { charset += uppercase }
        if settings.includeLowercase { charset += lowercase }
        if settings.includeNumbers { charset += numbers }
        if settings.includeSymbols { charset += symbols }

        guard !charset.isEmpty else { return "" }

        var password = ""
        let charArray = Array(charset)
        for _ in 0..<settings.length {
            let index = Int.random(in: 0..<charArray.count)
            password.append(charArray[index])
        }

        return password
    }

    private func generatePassphrase(with settings: GeneratorSettings) -> String {
        let wordCount = settings.passphraseWordCount ?? 4
        let separator = settings.passphraseSeparator ?? "-"
        var words: [String] = []

        for _ in 0..<wordCount {
            let index = Int.random(in: 0..<effWordlist.count)
            words.append(effWordlist[index])
        }

        return words.joined(separator: separator)
    }
}
