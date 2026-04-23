import ActivityKit
import Foundation
import Combine

@available(iOS 16.2, *)
final class LiveActivityManager: ObservableObject {
    @Published var isActivityRunning = false
    private var currentActivity: Activity<GeneratorActivityAttributes>?
    private var expirationTimer: AnyCancellable?

    static let shared = LiveActivityManager()
    private init() {}

    func startActivity(password: String, strength: PasswordStrength, length: Int) {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }

        let attributes = GeneratorActivityAttributes()
        let state = GeneratorActivityAttributes.ContentState(
            password: password,
            strength: strength,
            length: length
        )

        do {
            let activity = try Activity.request(
                attributes: attributes,
                content: .init(state: state, staleDate: nil),
                pushType: nil
            )
            currentActivity = activity
            isActivityRunning = true
            startExpirationTimer()
        } catch {
            print("Live Activity start failed: \(error)")
        }
    }

    func updateActivity(password: String, strength: PasswordStrength, length: Int) {
        guard let activity = currentActivity else {
            startActivity(password: password, strength: strength, length: length)
            return
        }

        let state = GeneratorActivityAttributes.ContentState(
            password: password,
            strength: strength,
            length: length
        )

        Task {
            await activity.update(.init(state: state, staleDate: nil))
        }
        resetExpirationTimer()
    }

    func stopActivity() {
        guard let activity = currentActivity else { return }

        Task {
            await activity.end(nil, dismissalPolicy: .immediate)
        }
        currentActivity = nil
        isActivityRunning = false
        expirationTimer?.cancel()
    }

    private func startExpirationTimer() {
        expirationTimer?.cancel()
        expirationTimer = Timer.publish(every: 120, on: .main, in: .common)
            .autoconnect()
            .first()
            .sink { [weak self] _ in
                self?.stopActivity()
            }
    }

    private func resetExpirationTimer() {
        startExpirationTimer()
    }
}
