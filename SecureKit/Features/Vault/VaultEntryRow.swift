import SwiftUI

struct VaultEntryRow: View {
    let entry: VaultEntry
    @ObservedObject var vaultVM: VaultViewModel

    var body: some View {
        CyberCard(accentColor: Color("accentBlue"), hasLeftBorder: true) {
            HStack(spacing: 14) {
                entryIcon
                entryInfo
                Spacer()
                trailingInfo
            }
        }
    }

    private var entryIcon: some View {
        Group {
            if let login = entry as? LoginEntry,
               let faviconURL = vaultVM.faviconURL(for: login.url) {
                AsyncImage(url: faviconURL) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    default:
                        fallbackIcon
                    }
                }
            } else {
                fallbackIcon
            }
        }
        .frame(width: 40, height: 40)
        .background(Color("bgTertiary"))
        .clipShape(Circle())
    }

    private var fallbackIcon: some View {
        Image(systemName: entry.type.iconName)
            .font(.system(size: 18, weight: .semibold))
            .foregroundColor(Color("accentBlue"))
    }

    private var entryInfo: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(entry.title)
                .font(.largeSemiBold)
                .foregroundColor(Color("textPrimary"))
                .lineLimit(1)

            if let login = entry as? LoginEntry, let username = login.username {
                Text(username)
                    .font(.codeSmall)
                    .foregroundColor(Color("textSecondary"))
                    .lineLimit(1)
            }

            if let card = entry as? CardEntry {
                Text("•••• \(String(card.cardNumber.suffix(4)))")
                    .font(.codeSmall)
                    .foregroundColor(Color("textSecondary"))
            }
        }
    }

    private var trailingInfo: some View {
        VStack(alignment: .trailing, spacing: 6) {
            if let login = entry as? LoginEntry {
                SecurityBadge(status: loginSecurityStatus(login))
            }

            Text(entry.type.displayName)
                .font(.smallLabel)
                .foregroundColor(Color("textTertiary"))
                .padding(.horizontal, 8)
                .padding(.vertical, 3)
                .background(Color("bgTertiary"))
                .clipShape(Capsule())
        }
    }

    private func loginSecurityStatus(_ login: LoginEntry) -> SecurityStatus {
        if login.isBreached { return .breached }
        let result = PasswordStrength.calculate(from: login.password)
        if result.strength == .weak { return .weak }
        return .strong
    }
}
