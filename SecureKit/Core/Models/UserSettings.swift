import Foundation

struct UserSettings: Codable {
    var autoLockTimeout: TimeInterval
    var biometricEnabled: Bool
    var failedAttemptsLockout: Bool
    var defaultGeneratorSettings: GeneratorSettings

    static let `default` = UserSettings(
        autoLockTimeout: 60,
        biometricEnabled: false,
        failedAttemptsLockout: true,
        defaultGeneratorSettings: .default
    )
}
