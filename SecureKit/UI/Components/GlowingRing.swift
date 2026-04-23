import SwiftUI

struct GlowingRing: View {
    let progress: Double
    let score: Int
    let size: CGFloat
    let lineWidth: CGFloat
    let color: Color

    init(
        progress: Double,
        score: Int,
        size: CGFloat = 200,
        lineWidth: CGFloat = 12,
        color: Color = Color("accentBlue")
    ) {
        self.progress = progress
        self.score = score
        self.size = size
        self.lineWidth = lineWidth
        self.color = color
    }

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color("bgTertiary"), lineWidth: lineWidth)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    AngularGradient(
                        gradient: Gradient(colors: [color.opacity(0.6), color]),
                        center: .center,
                        startAngle: .degrees(0),
                        endAngle: .degrees(360 * progress)
                    ),
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .shadow(color: color.opacity(0.4), radius: 8)

            VStack(spacing: 2) {
                HStack(alignment: .firstTextBaseline, spacing: 0) {
                    Text("\(score)")
                        .font(.scoreDisplay)
                        .foregroundColor(Color("accentBlue"))
                    Text("/100")
                        .font(.heading3)
                        .foregroundColor(Color("textSecondary"))
                }
            }
        }
        .frame(width: size, height: size)
        .animation(.easeInOut(duration: 1.0), value: progress)
    }
}
