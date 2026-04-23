import Foundation

enum EntryType: String, Codable, CaseIterable, Identifiable {
    case login
    case card
    case identity
    case secureNote

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .login: return "Login"
        case .card: return "Card"
        case .identity: return "Identity"
        case .secureNote: return "Secure Note"
        }
    }

    var iconName: String {
        switch self {
        case .login: return "key.fill"
        case .card: return "creditcard.fill"
        case .identity: return "person.text.rectangle.fill"
        case .secureNote: return "doc.text.fill"
        }
    }
}
