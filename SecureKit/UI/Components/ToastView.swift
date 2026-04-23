import SwiftUI

struct ToastView: View {
    let message: String
    let icon: String

    init(_ message: String, icon: String = "checkmark.circle.fill") {
        self.message = message
        self.icon = icon
    }

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .foregroundColor(Color("matrixGreen"))
                .font(.system(size: 18, weight: .semibold))

            Text(message)
                .font(.bodySemiBold)
                .foregroundColor(Color("textPrimary"))
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(
            Color("bgSecondary")
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color("matrixGreen").opacity(0.3), lineWidth: 1)
                )
        )
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: Color("matrixGreen").opacity(0.2), radius: 10, x: 0, y: 4)
    }
}

struct ToastModifier: ViewModifier {
    @Binding var isShowing: Bool
    let message: String

    func body(content: Content) -> some View {
        ZStack {
            content
            if isShowing {
                VStack {
                    ToastView(message)
                        .transition(.move(edge: .top).combined(with: .opacity))
                        .padding(.top, 8)
                    Spacer()
                }
                .animation(.spring(response: 0.4, dampingFraction: 0.8), value: isShowing)
                .zIndex(100)
            }
        }
    }
}

extension View {
    func toast(isShowing: Binding<Bool>, message: String) -> some View {
        modifier(ToastModifier(isShowing: isShowing, message: message))
    }
}
