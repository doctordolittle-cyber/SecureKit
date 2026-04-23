import SwiftUI

struct AddEditEntryView: View {
    @ObservedObject var vaultVM: VaultViewModel
    let entry: VaultEntry?
    @Environment(\.dismiss) private var dismiss

    @State private var selectedType: EntryType = .login
    @State private var title: String = ""
    @State private var url: String = ""
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var notes: String = ""
    @State private var category: String = "Personal"
    // Card
    @State private var cardholderName: String = ""
    @State private var cardNumber: String = ""
    @State private var expiryMonth: Int = 1
    @State private var expiryYear: Int = 2026
    @State private var cvv: String = ""
    @State private var pin: String = ""
    // Identity
    @State private var fullName: String = ""
    @State private var email: String = ""
    @State private var phone: String = ""
    @State private var address: String = ""
    @State private var birthday: Date = Date()
    @State private var idNumber: String = ""
    // Secure Note
    @State private var noteText: String = ""

    @State private var passwordStrength: PasswordStrength = .weak

    private let categories = ["Work", "Personal", "Social", "Finance", "Shopping", "Other"]
    private let isEditing: Bool

    init(vaultVM: VaultViewModel, entry: VaultEntry?) {
        self.vaultVM = vaultVM
        self.entry = entry
        self.isEditing = entry != nil

        if let login = entry as? LoginEntry {
            _selectedType = State(initialValue: .login)
            _title = State(initialValue: login.title)
            _url = State(initialValue: login.url ?? "")
            _username = State(initialValue: login.username ?? "")
            _password = State(initialValue: login.password)
            _notes = State(initialValue: login.notes ?? "")
            _category = State(initialValue: login.category ?? "Personal")
        } else if let card = entry as? CardEntry {
            _selectedType = State(initialValue: .card)
            _title = State(initialValue: card.title)
            _cardholderName = State(initialValue: card.cardholderName)
            _cardNumber = State(initialValue: card.cardNumber)
            _expiryMonth = State(initialValue: card.expiryMonth)
            _expiryYear = State(initialValue: card.expiryYear)
            _cvv = State(initialValue: card.cvv)
            _pin = State(initialValue: card.pin ?? "")
            _notes = State(initialValue: card.notes ?? "")
        } else if let identity = entry as? IdentityEntry {
            _selectedType = State(initialValue: .identity)
            _title = State(initialValue: identity.title)
            _fullName = State(initialValue: identity.fullName ?? "")
            _email = State(initialValue: identity.email ?? "")
            _phone = State(initialValue: identity.phone ?? "")
            _address = State(initialValue: identity.address ?? "")
            _birthday = State(initialValue: identity.birthday ?? Date())
            _idNumber = State(initialValue: identity.idNumber ?? "")
            _notes = State(initialValue: identity.notes ?? "")
        } else if let note = entry as? SecureNoteEntry {
            _selectedType = State(initialValue: .secureNote)
            _title = State(initialValue: note.title)
            _noteText = State(initialValue: note.note)
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color("bgSheet").ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        if !isEditing { typeSelector }

                        Group {
                            switch selectedType {
                            case .login: loginForm
                            case .card: cardForm
                            case .identity: identityForm
                            case .secureNote: secureNoteForm
                            }
                        }

                        CyberButton(isEditing ? "Update" : "Save", icon: "checkmark.circle.fill") {
                            saveEntry()
                        }
                        .disabled(title.isEmpty)
                        .opacity(title.isEmpty ? 0.5 : 1)
                        .padding(.top, 8)
                    }
                    .padding(20)
                }
                .scrollContentBackground(.hidden)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(isEditing ? "Edit Entry" : "Add Entry")
                        .font(.heading3)
                        .foregroundColor(Color("textPrimary"))
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(Color("textSecondary"))
                    }
                }
            }
        }
    }

    private var typeSelector: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Entry Type")
                .font(.captionMedium)
                .foregroundColor(Color("textSecondary"))

            HStack(spacing: 8) {
                ForEach(EntryType.allCases) { type in
                    Button {
                        withAnimation(.spring(response: 0.3)) {
                            selectedType = type
                        }
                    } label: {
                        VStack(spacing: 6) {
                            Image(systemName: type.iconName)
                                .font(.system(size: 18))
                            Text(type.displayName)
                                .font(.smallLabel)
                        }
                        .foregroundColor(selectedType == type ? Color("textOnBlue") : Color("textSecondary"))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(selectedType == type ? Color("accentBlue") : Color("bgTertiary"))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }
        }
    }

    private var loginForm: some View {
        VStack(spacing: 14) {
            formField("Title", text: $title, placeholder: "e.g. GitHub", required: true)
            formField("URL", text: $url, placeholder: "https://github.com", keyboard: .URL, font: .codeSmall)
            formField("Username / Email", text: $username, placeholder: "user@example.com", font: .codeSmall)

            VStack(alignment: .leading, spacing: 8) {
                Text("Password")
                    .font(.captionMedium)
                    .foregroundColor(Color("textSecondary"))

                HStack(spacing: 8) {
                    CyberTextField(
                        placeholder: "Enter password",
                        text: $password,
                        isSecure: true,
                        font: .password
                    )

                    Button {
                        let gen = PasswordGeneratorService.shared
                        password = gen.generate(with: .default)
                    } label: {
                        Image(systemName: "arrow.triangle.2.circlepath")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(Color("accentBlue"))
                            .frame(width: 48, height: 48)
                            .background(Color("bgInput"))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color("dividerBorder"), lineWidth: 1)
                            )
                    }
                }

                if !password.isEmpty {
                    PasswordStrengthBar(strength: PasswordStrength.calculate(from: password).strength)
                }
            }

            formField("Notes", text: $notes, placeholder: "Additional notes...", isMultiline: true)
            categoryPicker
        }
    }

    private var cardForm: some View {
        VStack(spacing: 14) {
            formField("Title", text: $title, placeholder: "e.g. Visa Gold", required: true)
            formField("Cardholder Name", text: $cardholderName, placeholder: "John Doe")
            formField("Card Number", text: $cardNumber, placeholder: "4242 4242 4242 4242", keyboard: .numberPad, font: .codeSmall)

            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Month")
                        .font(.captionMedium)
                        .foregroundColor(Color("textSecondary"))
                    Picker("", selection: $expiryMonth) {
                        ForEach(1...12, id: \.self) { Text(String(format: "%02d", $0)).tag($0) }
                    }
                    .pickerStyle(.menu)
                    .tint(Color("accentBlue"))
                    .padding(10)
                    .background(Color("bgInput"))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                VStack(alignment: .leading, spacing: 6) {
                    Text("Year")
                        .font(.captionMedium)
                        .foregroundColor(Color("textSecondary"))
                    Picker("", selection: $expiryYear) {
                        ForEach(2024...2040, id: \.self) { Text(String($0)).tag($0) }
                    }
                    .pickerStyle(.menu)
                    .tint(Color("accentBlue"))
                    .padding(10)
                    .background(Color("bgInput"))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }

            formField("CVV", text: $cvv, placeholder: "123", keyboard: .numberPad, isSecure: true, font: .codeSmall)
            formField("PIN", text: $pin, placeholder: "Optional", keyboard: .numberPad, isSecure: true, font: .codeSmall)
            formField("Notes", text: $notes, placeholder: "Additional notes...", isMultiline: true)
        }
    }

    private var identityForm: some View {
        VStack(spacing: 14) {
            formField("Title", text: $title, placeholder: "e.g. Personal ID", required: true)
            formField("Full Name", text: $fullName, placeholder: "John Doe")
            formField("Email", text: $email, placeholder: "john@example.com", keyboard: .emailAddress)
            formField("Phone", text: $phone, placeholder: "+1 (555) 000-0000", keyboard: .phonePad)
            formField("Address", text: $address, placeholder: "123 Main St...", isMultiline: true)

            VStack(alignment: .leading, spacing: 6) {
                Text("Birthday")
                    .font(.captionMedium)
                    .foregroundColor(Color("textSecondary"))
                DatePicker("", selection: $birthday, displayedComponents: .date)
                    .datePickerStyle(.compact)
                    .tint(Color("accentBlue"))
                    .padding(10)
                    .background(Color("bgInput"))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            formField("Passport / ID Number", text: $idNumber, placeholder: "AB1234567", font: .codeSmall)
            formField("Notes", text: $notes, placeholder: "Additional notes...", isMultiline: true)
        }
    }

    private var secureNoteForm: some View {
        VStack(spacing: 14) {
            formField("Title", text: $title, placeholder: "e.g. Recovery Codes", required: true)

            VStack(alignment: .leading, spacing: 6) {
                Text("Note")
                    .font(.captionMedium)
                    .foregroundColor(Color("textSecondary"))

                TextEditor(text: $noteText)
                    .font(.bodyRegular)
                    .foregroundColor(Color("textPrimary"))
                    .scrollContentBackground(.hidden)
                    .frame(minHeight: 200)
                    .padding(12)
                    .background(Color("bgInput"))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color("dividerBorder"), lineWidth: 1)
                    )
            }
        }
    }

    private var categoryPicker: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Category")
                .font(.captionMedium)
                .foregroundColor(Color("textSecondary"))

            Picker("", selection: $category) {
                ForEach(categories, id: \.self) { Text($0).tag($0) }
            }
            .pickerStyle(.menu)
            .tint(Color("accentBlue"))
            .padding(10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color("bgInput"))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }

    private func formField(
        _ label: String,
        text: Binding<String>,
        placeholder: String,
        keyboard: UIKeyboardType = .default,
        isSecure: Bool = false,
        isMultiline: Bool = false,
        required: Bool = false,
        font: Font = .bodyRegular
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 4) {
                Text(label)
                    .font(.captionMedium)
                    .foregroundColor(Color("textSecondary"))
                if required {
                    Text("*")
                        .font(.captionRegular)
                        .foregroundColor(Color("breached"))
                }
            }

            if isMultiline {
                TextEditor(text: text)
                    .font(font)
                    .foregroundColor(Color("textPrimary"))
                    .scrollContentBackground(.hidden)
                    .frame(minHeight: 80)
                    .padding(12)
                    .background(Color("bgInput"))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color("dividerBorder"), lineWidth: 1)
                    )
            } else {
                CyberTextField(
                    placeholder: placeholder,
                    text: text,
                    isSecure: isSecure,
                    font: font,
                    keyboardType: keyboard
                )
            }
        }
    }

    private func saveEntry() {
        if isEditing {
            updateExistingEntry()
        } else {
            createNewEntry()
        }
        dismiss()
    }

    private func createNewEntry() {
        switch selectedType {
        case .login:
            let e = LoginEntry(
                title: title, url: url.isEmpty ? nil : url,
                username: username.isEmpty ? nil : username,
                password: password, notes: notes.isEmpty ? nil : notes,
                category: category
            )
            vaultVM.addEntry(e)
        case .card:
            let e = CardEntry(
                title: title, cardholderName: cardholderName,
                cardNumber: cardNumber, expiryMonth: expiryMonth,
                expiryYear: expiryYear, cvv: cvv,
                pin: pin.isEmpty ? nil : pin, notes: notes.isEmpty ? nil : notes
            )
            vaultVM.addEntry(e)
        case .identity:
            let e = IdentityEntry(
                title: title,
                fullName: fullName.isEmpty ? nil : fullName,
                email: email.isEmpty ? nil : email,
                phone: phone.isEmpty ? nil : phone,
                address: address.isEmpty ? nil : address,
                birthday: birthday, idNumber: idNumber.isEmpty ? nil : idNumber,
                notes: notes.isEmpty ? nil : notes
            )
            vaultVM.addEntry(e)
        case .secureNote:
            let e = SecureNoteEntry(title: title, note: noteText)
            vaultVM.addEntry(e)
        }
    }

    private func updateExistingEntry() {
        guard let entry else { return }
        entry.title = title
        entry.category = category

        if let login = entry as? LoginEntry {
            login.url = url.isEmpty ? nil : url
            login.username = username.isEmpty ? nil : username
            login.password = password
            login.notes = notes.isEmpty ? nil : notes
            login.lastPasswordChange = Date()
        } else if let card = entry as? CardEntry {
            card.cardholderName = cardholderName
            card.cardNumber = cardNumber
            card.expiryMonth = expiryMonth
            card.expiryYear = expiryYear
            card.cvv = cvv
            card.pin = pin.isEmpty ? nil : pin
            card.notes = notes.isEmpty ? nil : notes
        } else if let identity = entry as? IdentityEntry {
            identity.fullName = fullName.isEmpty ? nil : fullName
            identity.email = email.isEmpty ? nil : email
            identity.phone = phone.isEmpty ? nil : phone
            identity.address = address.isEmpty ? nil : address
            identity.birthday = birthday
            identity.idNumber = idNumber.isEmpty ? nil : idNumber
            identity.notes = notes.isEmpty ? nil : notes
        } else if let note = entry as? SecureNoteEntry {
            note.note = noteText
        }

        vaultVM.updateEntry(entry)
    }
}
