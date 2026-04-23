import SwiftUI

struct MatrixRainView: View {
    let columnCount: Int
    @State private var offsets: [CGFloat]
    @State private var speeds: [Double]
    @State private var characters: [[String]]

    private let matrixChars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789@#$%&*!?<>{}[]"

    init(columnCount: Int = 15) {
        self.columnCount = columnCount
        _offsets = State(initialValue: (0..<columnCount).map { _ in CGFloat.random(in: -500...0) })
        _speeds = State(initialValue: (0..<columnCount).map { _ in Double.random(in: 2...6) })
        _characters = State(initialValue: (0..<columnCount).map { _ in
            (0..<20).map { _ in
                String("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789@#$%&*!?<>{}[]".randomElement()!)
            }
        })
    }

    var body: some View {
        Canvas { context, size in
            let colWidth = size.width / CGFloat(columnCount)

            for col in 0..<columnCount {
                let chars = characters[col]
                let offset = offsets[col]

                for (row, char) in chars.enumerated() {
                    let y = offset + CGFloat(row) * 20
                    guard y > -20 && y < size.height + 20 else { continue }

                    let alpha = max(0, 1.0 - Double(row) / Double(chars.count))
                    let color = Color("matrixGreen").opacity(alpha * 0.7)

                    context.drawLayer { ctx in
                        ctx.opacity = alpha * 0.7
                        let point = CGPoint(x: colWidth * CGFloat(col) + colWidth / 2, y: y)
                        ctx.draw(
                            Text(char)
                                .font(.system(size: 14, weight: .medium, design: .monospaced))
                                .foregroundColor(color),
                            at: point
                        )
                    }
                }
            }
        }
        .onAppear {
            animate()
        }
    }

    private func animate() {
        for i in 0..<columnCount {
            withAnimation(
                .linear(duration: speeds[i])
                .repeatForever(autoreverses: false)
            ) {
                offsets[i] = 800
            }
        }

        Timer.scheduledTimer(withTimeInterval: 0.3, repeats: true) { _ in
            for col in 0..<columnCount {
                let randomRow = Int.random(in: 0..<characters[col].count)
                characters[col][randomRow] = String(matrixChars.randomElement()!)
            }
        }
    }
}
