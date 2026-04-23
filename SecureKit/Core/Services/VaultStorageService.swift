import Foundation
import Combine

protocol VaultStorageServiceProtocol {
    func saveEntries(_ entries: [VaultEntry])
    func loadEntries() -> [VaultEntry]
    func savePassword(_ password: String, for entryID: UUID) -> Bool
    func loadPassword(for entryID: UUID) -> String?
    func deletePassword(for entryID: UUID) -> Bool
    func eraseAllData()
}

final class VaultStorageService: VaultStorageServiceProtocol {
    static let shared = VaultStorageService()
    private let keychain: KeychainService
    private let userDefaults: UserDefaults
    private let entriesKey = "vault_entries"

    private init(
        keychain: KeychainService = .shared,
        userDefaults: UserDefaults = .standard
    ) {
        self.keychain = keychain
        self.userDefaults = userDefaults
    }

    func saveEntries(_ entries: [VaultEntry]) {
        let wrappers = entries.map { EntryCodableWrapper(entry: $0) }
        if let data = try? JSONEncoder().encode(wrappers) {
            userDefaults.set(data, forKey: entriesKey)
        }
    }

    func loadEntries() -> [VaultEntry] {
        guard let data = userDefaults.data(forKey: entriesKey) else { return [] }
        let wrappers = (try? JSONDecoder().decode([EntryCodableWrapper].self, from: data)) ?? []
        return wrappers.compactMap { $0.entry }
    }

    func savePassword(_ password: String, for entryID: UUID) -> Bool {
        keychain.saveString(password, for: "entry_\(entryID.uuidString)")
    }

    func loadPassword(for entryID: UUID) -> String? {
        keychain.loadString(for: "entry_\(entryID.uuidString)")
    }

    func deletePassword(for entryID: UUID) -> Bool {
        keychain.delete(for: "entry_\(entryID.uuidString)")
    }

    func eraseAllData() {
        userDefaults.removeObject(forKey: entriesKey)
        userDefaults.removeObject(forKey: "has_completed_onboarding")
        userDefaults.removeObject(forKey: "user_settings")
        userDefaults.removeObject(forKey: "generator_history")
        userDefaults.removeObject(forKey: "security_audit")
        keychain.deleteAll()
    }
}

private struct EntryCodableWrapper: Codable {
    let type: EntryType
    let data: Data

    init(entry: VaultEntry) {
        self.type = entry.type
        let encoder = JSONEncoder()
        switch entry.type {
        case .login:
            self.data = (try? encoder.encode(entry as! LoginEntry)) ?? Data()
        case .card:
            self.data = (try? encoder.encode(entry as! CardEntry)) ?? Data()
        case .identity:
            self.data = (try? encoder.encode(entry as! IdentityEntry)) ?? Data()
        case .secureNote:
            self.data = (try? encoder.encode(entry as! SecureNoteEntry)) ?? Data()
        }
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        type = try container.decode(EntryType.self, forKey: .type)
        data = try container.decode(Data.self, forKey: .data)
    }

    var entry: VaultEntry? {
        let decoder = JSONDecoder()
        switch type {
        case .login: return try? decoder.decode(LoginEntry.self, from: data)
        case .card: return try? decoder.decode(CardEntry.self, from: data)
        case .identity: return try? decoder.decode(IdentityEntry.self, from: data)
        case .secureNote: return try? decoder.decode(SecureNoteEntry.self, from: data)
        }
    }
}
