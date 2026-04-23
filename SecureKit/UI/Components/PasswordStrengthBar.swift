import SwiftUI

struct PasswordStrengthBar: View {
    let strength: PasswordStrength
    let showLabel: Bool

    init(strength: PasswordStrength, showLabel: Bool = true) {
        self.strength = strength
        self.showLabel = showLabel
    }

    var body: some View {
        VStack(spacing: 6) {
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color("bgTertiary"))
                        .frame(height: 6)

                    RoundedRectangle(cornerRadius: 4)
                        .fill(strength.color)
                        .frame(width: geometry.size.width * strength.progress, height: 6)
                        .animation(.easeInOut(duration: 0.4), value: strength)
                }
            }
            .frame(height: 6)

            if showLabel {
                HStack {
                    Spacer()
                    Text(strength.displayName)
                        .font(.smallLabel)
                        .fontWeight(.bold)
                        .foregroundColor(strength.color)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 3)
                        .background(strength.color.opacity(0.15))
                        .clipShape(Capsule())
                }
            }
        }
    }
}
