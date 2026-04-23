import Foundation

struct GeneratorSettings: Codable, Hashable {
    var length: Int
    var includeUppercase: Bool
    var includeLowercase: Bool
    var includeNumbers: Bool
    var includeSymbols: Bool
    var excludeAmbiguous: Bool
    var isPassphrase: Bool
    var passphraseWordCount: Int?
    var passphraseSeparator: String?

    static let `default` = GeneratorSettings(
        length: 16,
        includeUppercase: true,
        includeLowercase: true,
        includeNumbers: true,
        includeSymbols: true,
        excludeAmbiguous: false,
        isPassphrase: false,
        passphraseWordCount: 4,
        passphraseSeparator: "-"
    )
}
