import ActivityKit
import Foundation

struct GeneratorActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var password: String
        var strength: PasswordStrength
        var length: Int
    }
}

enum PasswordStrength: String, Codable, Hashable {
    case weak
    case medium
    case strong

    var displayName: String {
        switch self {
        case .weak: return "WEAK"
        case .medium: return "MEDIUM"
        case .strong: return "STRONG"
        }
    }
}
