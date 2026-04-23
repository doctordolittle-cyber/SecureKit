import SwiftUI

struct CyberCard<Content: View>: View {
    let accentColor: Color
    let hasLeftBorder: Bool
    let hasGlow: Bool
    let content: () -> Content

    init(
        accentColor: Color = Color("accentBlue"),
        hasLeftBorder: Bool = false,
        hasGlow: Bool = false,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.accentColor = accentColor
        self.hasLeftBorder = hasLeftBorder
        self.hasGlow = hasGlow
        self.content = content
    }

    var body: some View {
        content()
            .padding(16)
            .background(Color("bgSecondary"))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color("dividerBorder"), lineWidth: 0.5)
            )
            .overlay(alignment: .leading) {
                if hasLeftBorder {
                    RoundedRectangle(cornerRadius: 2)
                        .fill(accentColor)
                        .frame(width: 3)
                        .padding(.vertical, 8)
                }
            }
            .shadow(color: hasGlow ? accentColor.opacity(0.15) : .clear, radius: 12, x: 0, y: 4)
    }
}
