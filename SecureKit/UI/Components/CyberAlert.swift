import SwiftUI

struct CyberAlert: View {
    let title: String
    let message: String
    let primaryButton: String
    let secondaryButton: String?
    let destructive: Bool
    let onPrimary: () -> Void
    let onSecondary: (() -> Void)?

    init(
        title: String,
        message: String,
        primaryButton: String,
        secondaryButton: String? = nil,
        destructive: Bool = false,
        onPrimary: @escaping () -> Void,
        onSecondary: (() -> Void)? = nil
    ) {
        self.title = title
        self.message = message
        self.primaryButton = primaryButton
        self.secondaryButton = secondaryButton
        self.destructive = destructive
        self.onPrimary = onPrimary
        self.onSecondary = onSecondary
    }

    var body: some View {
        ZStack {
            Color.black.opacity(0.6)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                VStack(spacing: 10) {
                    Text(title)
                        .font(.heading3)
                        .foregroundColor(destructive ? Color("breached") : Color("accentBlue"))
                        .multilineTextAlignment(.center)

                    Text(message)
                        .font(.bodyRegular)
                        .foregroundColor(Color("textSecondary"))
                        .multilineTextAlignment(.center)
                }

                VStack(spacing: 10) {
                    CyberButton(
                        primaryButton,
                        style: destructive ? .destructive : .primary,
                        action: onPrimary
                    )

                    if let secondaryButton {
                        CyberButton(
                            secondaryButton,
                            style: .outlined,
                            action: { onSecondary?() }
                        )
                    }
                }
            }
            .padding(24)
            .background(Color("bgSheet"))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color("dividerBorder"), lineWidth: 1)
            )
            .padding(.horizontal, 32)
            .shadow(color: (destructive ? Color("breached") : Color("accentBlue")).opacity(0.15), radius: 20)
        }
    }
}
