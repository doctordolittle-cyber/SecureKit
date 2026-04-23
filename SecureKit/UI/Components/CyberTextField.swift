import SwiftUI

struct CyberTextField: View {
    let placeholder: String
    @Binding var text: String
    var isSecure: Bool = false
    var font: Font = .password
    var keyboardType: UIKeyboardType = .default

    @State private var isRevealed: Bool = false

    var body: some View {
        HStack(spacing: 12) {
            Group {
                if isSecure && !isRevealed {
                    SecureField("", text: $text)
                        .font(font)
                        .foregroundColor(Color("textPrimary"))
                } else {
                    TextField("", text: $text)
                        .font(font)
                        .foregroundColor(Color("textPrimary"))
                        .keyboardType(keyboardType)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                }
            }
            .placeholder(when: text.isEmpty) {
                Text(placeholder)
                    .font(.bodyRegular)
                    .foregroundColor(Color("textTertiary"))
            }

            if isSecure {
                Button {
                    isRevealed.toggle()
                } label: {
                    Image(systemName: isRevealed ? "eye.slash.fill" : "eye.fill")
                        .foregroundColor(Color("textSecondary"))
                        .font(.system(size: 18))
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(Color("bgInput"))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color("dividerBorder"), lineWidth: 1)
        )
    }
}

extension View {
    func placeholder<Content: View>(
        when shouldShow: Bool,
        alignment: Alignment = .leading,
        @ViewBuilder placeholder: () -> Content
    ) -> some View {
        ZStack(alignment: alignment) {
            placeholder().opacity(shouldShow ? 1 : 0)
            self
        }
    }
}
