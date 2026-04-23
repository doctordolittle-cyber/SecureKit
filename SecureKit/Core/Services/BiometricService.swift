import Foundation
import LocalAuthentication
import Combine

protocol BiometricServiceProtocol {
    var biometricType: BiometricType { get }
    func authenticate() -> AnyPublisher<Bool, Never>
    func canUseBiometrics() -> Bool
}

enum BiometricType {
    case faceID
    case touchID
    case none

    var displayName: String {
        switch self {
        case .faceID: return "Face ID"
        case .touchID: return "Touch ID"
        case .none: return "None"
        }
    }

    var iconName: String {
        switch self {
        case .faceID: return "faceid"
        case .touchID: return "touchid"
        case .none: return "lock.fill"
        }
    }
}

final class BiometricService: BiometricServiceProtocol {
    static let shared = BiometricService()

    private init() {}

    var biometricType: BiometricType {
        let context = LAContext()
        var error: NSError?

        guard context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) else {
            return .none
        }

        switch context.biometryType {
        case .faceID: return .faceID
        case .touchID: return .touchID
        default: return .none
        }
    }

    func canUseBiometrics() -> Bool {
        let context = LAContext()
        var error: NSError?
        return context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error)
    }

    func authenticate() -> AnyPublisher<Bool, Never> {
        Future<Bool, Never> { promise in
            let context = LAContext()
            var error: NSError?

            guard context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) else {
                promise(.success(false))
                return
            }

            context.evaluatePolicy(
                .deviceOwnerAuthenticationWithBiometrics,
                localizedReason: "Unlock your vault"
            ) { success, _ in
                DispatchQueue.main.async {
                    promise(.success(success))
                }
            }
        }
        .eraseToAnyPublisher()
    }
}
