import ActivityKit
import WidgetKit
import SwiftUI

struct GeneratorLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: GeneratorActivityAttributes.self) { context in
            lockScreenView(context: context)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.center) {
                    VStack(spacing: 8) {
                        Text("SecureKit Generator")
                            .font(.custom("Orbitron-Bold", size: 14))
                            .foregroundColor(.cyan)

                        Text(context.state.password)
                            .font(.custom("JetBrainsMono-Bold", size: 16))
                            .foregroundColor(.white)
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)

                        HStack(spacing: 8) {
                            strengthDot(context.state.strength)
                            Text(context.state.strength.displayName)
                                .font(.custom("Inter18pt-Medium", size: 12))
                                .foregroundColor(strengthColor(context.state.strength))
                            Spacer()
                            Text("Length: \(context.state.length)")
                                .font(.custom("JetBrainsMono-Regular", size: 12))
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.horizontal, 4)
                }
            } compactLeading: {
                Image(systemName: "key.fill")
                    .foregroundColor(.cyan)
            } compactTrailing: {
                strengthDot(context.state.strength)
            } minimal: {
                Image(systemName: "key.fill")
                    .foregroundColor(.cyan)
            }
        }
    }

    @ViewBuilder
    private func lockScreenView(context: ActivityViewContext<GeneratorActivityAttributes>) -> some View {
        HStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Password Generator")
                    .font(.custom("Orbitron-Bold", size: 14))
                    .foregroundColor(.cyan)

                Text(context.state.password)
                    .font(.custom("JetBrainsMono-Bold", size: 18))
                    .foregroundColor(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
            }

            Spacer()

            VStack(spacing: 4) {
                strengthDot(context.state.strength)
                Text(context.state.strength.displayName)
                    .font(.custom("Inter18pt-Medium", size: 10))
                    .foregroundColor(strengthColor(context.state.strength))
            }
        }
        .padding(16)
        .background(Color(red: 0.039, green: 0.055, blue: 0.078))
    }

    @ViewBuilder
    private func strengthDot(_ strength: PasswordStrength) -> some View {
        Circle()
            .fill(strengthColor(strength))
            .frame(width: 10, height: 10)
    }

    private func strengthColor(_ strength: PasswordStrength) -> Color {
        switch strength {
        case .weak: return Color(red: 1.0, green: 0.302, blue: 0.302)
        case .medium: return Color(red: 1.0, green: 0.722, blue: 0.0)
        case .strong: return Color(red: 0.0, green: 1.0, blue: 0.533)
        }
    }
}
