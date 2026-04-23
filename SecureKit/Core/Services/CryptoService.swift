import Foundation
import CryptoKit

protocol CryptoServiceProtocol {
    func hashSHA256(_ input: String) -> String
    func hashSHA1(_ input: String) -> String
    func encrypt(data: Data, password: String) throws -> Data
    func decrypt(data: Data, password: String) throws -> Data
}

final class CryptoService: CryptoServiceProtocol, Sendable {
    static let shared = CryptoService()

    private init() {}

    func hashSHA256(_ input: String) -> String {
        let inputData = Data(input.utf8)
        let hashed = SHA256.hash(data: inputData)
        return hashed.compactMap { String(format: "%02x", $0) }.joined()
    }

    func hashSHA1(_ input: String) -> String {
        let inputData = Data(input.utf8)
        let hashed = Insecure.SHA1.hash(data: inputData)
        return hashed.map { String(format: "%02x", $0) }.joined().uppercased()
    }

    func encrypt(data: Data, password: String) throws -> Data {
        let key = deriveKey(from: password)
        let sealedBox = try AES.GCM.seal(data, using: key)
        guard let combined = sealedBox.combined else {
            throw CryptoError.encryptionFailed
        }
        return combined
    }

    func decrypt(data: Data, password: String) throws -> Data {
        let key = deriveKey(from: password)
        let sealedBox = try AES.GCM.SealedBox(combined: data)
        return try AES.GCM.open(sealedBox, using: key)
    }

    private func deriveKey(from password: String) -> SymmetricKey {
        let passwordData = Data(password.utf8)
        let hash = SHA256.hash(data: passwordData)
        return SymmetricKey(data: hash)
    }
}

enum CryptoError: LocalizedError {
    case encryptionFailed
    case decryptionFailed

    var errorDescription: String? {
        switch self {
        case .encryptionFailed: return "Encryption failed"
        case .decryptionFailed: return "Decryption failed"
        }
    }
}
