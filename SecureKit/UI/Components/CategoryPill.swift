import SwiftUI

struct CategoryPill: View {
    let title: String
    let isActive: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(isActive ? .heading4 : .captionMedium)
                .foregroundColor(isActive ? Color("textOnBlue") : Color("textSecondary"))
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isActive ? Color("accentBlue") : Color("bgTertiary"))
                .clipShape(Capsule())
        }
    }
}
