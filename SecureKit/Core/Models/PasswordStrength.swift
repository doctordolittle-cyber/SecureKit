import SwiftUI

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

    var color: Color {
        switch self {
        case .weak: return Color("weakPassword")
        case .medium: return Color("mediumPassword")
        case .strong: return Color("strongPassword")
        }
    }

    var progress: Double {
        switch self {
        case .weak: return 0.33
        case .medium: return 0.66
        case .strong: return 1.0
        }
    }

    static func calculate(from password: String) -> (strength: PasswordStrength, score: Int) {
        var score = 0
        if password.count >= 8 { score += 20 }
        if password.count >= 12 { score += 20 }
        if password.count >= 16 { score += 10 }
        if password.rangeOfCharacter(from: .uppercaseLetters) != nil { score += 15 }
        if password.rangeOfCharacter(from: .lowercaseLetters) != nil { score += 10 }
        if password.rangeOfCharacter(from: .decimalDigits) != nil { score += 15 }
        let specialChars = CharacterSet(charactersIn: "!@#$%^&*()-_=+[]{}|;:',.<>?/`~")
        if password.rangeOfCharacter(from: specialChars) != nil { score += 10 }
        score = min(score, 100)

        let strength: PasswordStrength
        if score < 40 {
            strength = .weak
        } else if score < 70 {
            strength = .medium
        } else {
            strength = .strong
        }
        return (strength, score)
    }
}
