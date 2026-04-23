import Foundation

enum VaultCategory: String, CaseIterable, Identifiable {
    case all
    case login
    case card
    case note
    case identity
    case secureNote

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .all: return "All"
        case .login: return "Login"
        case .card: return "Card"
        case .note: return "Note"
        case .identity: return "Identity"
        case .secureNote: return "Secure Note"
        }
    }

    var iconName: String {
        switch self {
        case .all: return "square.grid.2x2.fill"
        case .login: return "key.fill"
        case .card: return "creditcard.fill"
        case .note: return "doc.text.fill"
        case .identity: return "person.text.rectangle.fill"
        case .secureNote: return "lock.doc.fill"
        }
    }
}
