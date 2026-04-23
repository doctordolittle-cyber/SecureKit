import SwiftUI

enum CyberButtonStyle {
    case primary
    case secondary
    case destructive
    case outlined

    var backgroundColor: Color {
        switch self {
        case .primary: return Color("accentBlue")
        case .secondary: return Color("accentPurple")
        case .destructive: return Color("breached")
        case .outlined: return .clear
        }
    }

    var foregroundColor: Color {
        switch self {
        case .primary: return Color("textOnBlue")
        case .secondary: return .white
        case .destructive: return .white
        case .outlined: return Color("accentBlue")
        }
    }

    var borderColor: Color {
        switch self {
        case .outlined: return Color("accentBlue")
        default: return .clear
        }
    }
}

struct CyberButton: View {
    let title: String
    let icon: String?
    let style: CyberButtonStyle
    let action: () -> Void

    init(
        _ title: String,
        icon: String? = nil,
        style: CyberButtonStyle = .primary,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.icon = icon
        self.style = style
        self.action = action
    }

    var body: some View {
        Button(action: {
            let impactFeedback = UIImpactFeedbackGenerator(style: .medium)
            impactFeedback.impactOccurred()
            action()
        }) {
            HStack(spacing: 8) {
                if let icon {
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .semibold))
                }
                Text(title)
                    .font(.buttonOrbitron)
            }
            .foregroundColor(style.foregroundColor)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(style.backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(style.borderColor, lineWidth: style == .outlined ? 1.5 : 0)
            )
        }
    }
}
