import SwiftUI

struct EntryDetailView: View {
    let entry: VaultEntry
    @ObservedObject var vaultVM: VaultViewModel
    @State private var showPassword = false
    @State private var showEditSheet = false
    @State private var showDeleteAlert = false
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color("bgPrimary").ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    detailHeader
                    detailFields
                    if let login = entry as? LoginEntry { securityAnalysis(login) }
                    quickActions
                }
                .padding(20)
            }
            .scrollContentBackground(.hidden)

            if vaultVM.showToast, let msg = vaultVM.toastMessage {
                VStack {
                    ToastView(msg)
                        .transition(.move(edge: .top).combined(with: .opacity))
                    Spacer()
                }
                .padding(.top, 8)
                .animation(.spring(response: 0.4, dampingFraction: 0.8), value: vaultVM.showToast)
                .zIndex(100)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text(entry.title)
                    .font(.heading3)
                    .foregroundColor(Color("textPrimary"))
            }
        }
        .sheet(isPresented: $showEditSheet) {
            AddEditEntryView(vaultVM: vaultVM, entry: entry)
                .sheetBackground(Color("bgSheet"))
        }
        .overlay {
            if showDeleteAlert {
                CyberAlert(
                    title: "Delete Entry",
                    message: "Are you sure you want to delete \"\(entry.title)\"?",
                    primaryButton: "Delete",
                    secondaryButton: "Cancel",
                    destructive: true,
                    onPrimary: {
                        vaultVM.deleteEntry(entry)
                        dismiss()
                    },
                    onSecondary: { showDeleteAlert = false }
                )
            }
        }
    }

    private var detailHeader: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(Color("bgTertiary"))
                    .frame(width: 70, height: 70)

                if let login = entry as? LoginEntry,
                   let faviconURL = vaultVM.faviconURL(for: login.url) {
                    AsyncImage(url: faviconURL) { phase in
                        switch phase {
                        case .success(let image):
                            image.resizable().aspectRatio(contentMode: .fit).frame(width: 40, height: 40)
                        default:
                            Image(systemName: entry.type.iconName)
                                .font(.system(size: 30, weight: .semibold))
                                .foregroundColor(Color("accentBlue"))
                        }
                    }
                } else {
                    Image(systemName: entry.type.iconName)
                        .font(.system(size: 30, weight: .semibold))
                        .foregroundColor(Color("accentBlue"))
                }
            }

            Text(entry.title)
                .font(.heading2)
                .foregroundColor(Color("textPrimary"))

            Text(entry.type.displayName)
                .font(.captionMedium)
                .foregroundColor(Color("textTertiary"))
                .padding(.horizontal, 12)
                .padding(.vertical, 4)
                .background(Color("bgTertiary"))
                .clipShape(Capsule())
        }
    }

    @ViewBuilder
    private var detailFields: some View {
        CyberCard {
            VStack(spacing: 16) {
                if let login = entry as? LoginEntry {
                    loginFields(login)
                } else if let card = entry as? CardEntry {
                    cardFields(card)
                } else if let identity = entry as? IdentityEntry {
                    identityFields(identity)
                } else if let note = entry as? SecureNoteEntry {
                    noteFields(note)
                }
            }
        }
    }

    @ViewBuilder
    private func loginFields(_ login: LoginEntry) -> some View {
        if let url = login.url, !url.isEmpty {
            fieldRow(label: "Website", value: url, copyable: true)
        }
        if let username = login.username, !username.isEmpty {
            fieldRow(label: "Username", value: username, copyable: true)
        }
        passwordRow(login.password)
        if let notes = login.notes, !notes.isEmpty {
            fieldRow(label: "Notes", value: notes, copyable: false)
        }
    }

    @ViewBuilder
    private func cardFields(_ card: CardEntry) -> some View {
        fieldRow(label: "Cardholder", value: card.cardholderName, copyable: true)
        fieldRow(label: "Card Number", value: formatCardNumber(card.cardNumber), copyable: true, isCode: true)
        fieldRow(label: "Expiry", value: String(format: "%02d/%d", card.expiryMonth, card.expiryYear), copyable: true)
        secureFieldRow(label: "CVV", value: card.cvv)
        if let pin = card.pin, !pin.isEmpty {
            secureFieldRow(label: "PIN", value: pin)
        }
        if let notes = card.notes, !notes.isEmpty {
            fieldRow(label: "Notes", value: notes, copyable: false)
        }
    }

    @ViewBuilder
    private func identityFields(_ identity: IdentityEntry) -> some View {
        if let name = identity.fullName, !name.isEmpty { fieldRow(label: "Full Name", value: name, copyable: true) }
        if let email = identity.email, !email.isEmpty { fieldRow(label: "Email", value: email, copyable: true) }
        if let phone = identity.phone, !phone.isEmpty { fieldRow(label: "Phone", value: phone, copyable: true) }
        if let address = identity.address, !address.isEmpty { fieldRow(label: "Address", value: address, copyable: true) }
        if let idNumber = identity.idNumber, !idNumber.isEmpty { fieldRow(label: "ID Number", value: idNumber, copyable: true) }
        if let notes = identity.notes, !notes.isEmpty { fieldRow(label: "Notes", value: notes, copyable: false) }
    }

    @ViewBuilder
    private func noteFields(_ note: SecureNoteEntry) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Note")
                .font(.captionMedium)
                .foregroundColor(Color("textSecondary"))
            Text(note.note)
                .font(.bodyRegular)
                .foregroundColor(Color("textPrimary"))
        }
    }

    private func fieldRow(label: String, value: String, copyable: Bool, isCode: Bool = false) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.captionMedium)
                .foregroundColor(Color("textSecondary"))

            HStack {
                Text(value)
                    .font(isCode ? .codeMedium : .bodyRegular)
                    .foregroundColor(Color("textPrimary"))
                    .lineLimit(label == "Notes" ? nil : 1)

                Spacer()

                if copyable {
                    Button {
                        vaultVM.copyToClipboard(value, label: label)
                    } label: {
                        Image(systemName: "doc.on.doc")
                            .font(.system(size: 16))
                            .foregroundColor(Color("accentBlue"))
                    }
                }
            }

            Divider().background(Color("dividerBorder"))
        }
    }

    private func passwordRow(_ password: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Password")
                .font(.captionMedium)
                .foregroundColor(Color("textSecondary"))

            HStack {
                Text(showPassword ? password : String(repeating: "•", count: min(password.count, 20)))
                    .font(.codeMedium)
                    .foregroundColor(Color("textPrimary"))

                Spacer()

                Button {
                    showPassword.toggle()
                } label: {
                    Image(systemName: showPassword ? "eye.slash.fill" : "eye.fill")
                        .font(.system(size: 16))
                        .foregroundColor(Color("textSecondary"))
                }

                Button {
                    vaultVM.copyToClipboard(password, label: "Password")
                } label: {
                    Image(systemName: "doc.on.doc")
                        .font(.system(size: 16))
                        .foregroundColor(Color("accentBlue"))
                }
            }

            Divider().background(Color("dividerBorder"))
        }
    }

    private func secureFieldRow(label: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.captionMedium)
                .foregroundColor(Color("textSecondary"))
            HStack {
                Text(String(repeating: "•", count: value.count))
                    .font(.codeMedium)
                    .foregroundColor(Color("textPrimary"))
                Spacer()
                Button {
                    vaultVM.copyToClipboard(value, label: label)
                } label: {
                    Image(systemName: "doc.on.doc")
                        .font(.system(size: 16))
                        .foregroundColor(Color("accentBlue"))
                }
            }
            Divider().background(Color("dividerBorder"))
        }
    }

    @ViewBuilder
    private func securityAnalysis(_ login: LoginEntry) -> some View {
        CyberCard {
            VStack(alignment: .leading, spacing: 12) {
                Text("Security Analysis")
                    .font(.heading4)
                    .foregroundColor(Color("textPrimary"))

                let result = PasswordStrength.calculate(from: login.password)
                HStack {
                    Image(systemName: result.strength == .strong ? "checkmark.shield.fill" : "exclamationmark.shield.fill")
                        .foregroundColor(result.strength.color)
                    Text(result.strength == .strong ? "Strong Password" : result.strength == .medium ? "Medium Password" : "Weak Password")
                        .font(.bodySemiBold)
                        .foregroundColor(result.strength.color)
                }

                HStack {
                    Image(systemName: login.isBreached ? "xmark.shield.fill" : "checkmark.shield.fill")
                        .foregroundColor(login.isBreached ? Color("breached") : Color("matrixGreen"))
                    Text(login.isBreached ? "Found in \(login.breachCount ?? 0) data breach(es)!" : "No breaches detected")
                        .font(.bodyRegular)
                        .foregroundColor(login.isBreached ? Color("breached") : Color("matrixGreen"))
                }
            }
        }
    }

    private var quickActions: some View {
        VStack(spacing: 10) {
            if let login = entry as? LoginEntry, let urlStr = login.url, !urlStr.isEmpty {
                CyberButton("Open Website", icon: "safari", style: .outlined) {
                    if let url = URL(string: urlStr) {
                        UIApplication.shared.open(url)
                    }
                }
            }

            CyberButton("Copy Password", icon: "doc.on.doc", style: .outlined) {
                if let login = entry as? LoginEntry {
                    vaultVM.copyToClipboard(login.password, label: "Password")
                }
            }

            HStack(spacing: 10) {
                CyberButton("Edit", icon: "pencil", style: .secondary) {
                    showEditSheet = true
                }
                CyberButton("Delete", icon: "trash", style: .destructive) {
                    showDeleteAlert = true
                }
            }
        }
    }

    private func formatCardNumber(_ number: String) -> String {
        let clean = number.replacingOccurrences(of: " ", with: "")
        var formatted = ""
        for (index, char) in clean.enumerated() {
            if index > 0 && index % 4 == 0 { formatted += " " }
            formatted += String(char)
        }
        return formatted
    }
}
