import ActivityKit
import Foundation

struct GeneratorActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var password: String
        var strength: PasswordStrength
        var length: Int
    }
}
