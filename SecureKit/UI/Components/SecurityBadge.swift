import SwiftUI

enum SecurityStatus {
    case strong
    case weak
    case breached

    var icon: String {
        switch self {
        case .strong: return "checkmark.shield.fill"
        case .weak: return "exclamationmark.shield.fill"
        case .breached: return "xmark.shield.fill"
        }
    }

    var color: Color {
        switch self {
        case .strong: return Color("matrixGreen")
        case .weak: return Color("mediumPassword")
        case .breached: return Color("breached")
        }
    }
}

struct SecurityBadge: View {
    let status: SecurityStatus

    var body: some View {
        Image(systemName: status.icon)
            .font(.system(size: 18, weight: .semibold))
            .foregroundColor(status.color)
    }
}
