import Foundation
import Combine
import SwiftUI
import UniformTypeIdentifiers

final class SettingsViewModel: ObservableObject {
    @Published var settings: UserSettings
    @Published var showChangeMasterPassword: Bool = false
    @Published var showExportAlert: Bool = false
    @Published var showImportPicker: Bool = false
    @Published var showEraseConfirmation: Bool = false
    @Published var eraseConfirmStep: Int = 0
    @Published var exportPassword: String = ""
    @Published var importPassword: String = ""
    @Published var statusMessage: String?
    @Published var showStatus: Bool = false

    private var cancellables = Set<AnyCancellable>()
    private let storage: VaultStorageService
    private let keychain: KeychainService
    private let crypto: CryptoService
    private let settingsKey = "user_settings"

    var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }

    var buildNumber: String {
        Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    }

    init(
        storage: VaultStorageService = .shared,
        keychain: KeychainService = .shared,
        crypto: CryptoService = .shared
    ) {
        self.storage = storage
        self.keychain = keychain
        self.crypto = crypto

        if let data = UserDefaults.standard.data(forKey: settingsKey),
           let saved = try? JSONDecoder().decode(UserSettings.self, from: data) {
            self.settings = saved
        } else {
            self.settings = .default
        }

        setupBindings()
    }

    private func setupBindings() {
        $settings
            .dropFirst()
            .debounce(for: .milliseconds(300), scheduler: DispatchQueue.main)
            .sink { [weak self] settings in
                self?.saveSettings(settings)
            }
            .store(in: &cancellables)
    }

    private func saveSettings(_ settings: UserSettings) {
        if let data = try? JSONEncoder().encode(settings) {
            UserDefaults.standard.set(data, forKey: settingsKey)
        }
    }

    func exportVault() -> URL? {
        let entries = storage.loadEntries()
        guard let jsonData = try? JSONEncoder().encode(entries.map { EntryCodableExport(entry: $0, storage: storage) }) else {
            return nil
        }

        do {
            let encrypted = try crypto.encrypt(data: jsonData, password: exportPassword)
            let base64 = encrypted.base64EncodedString()
            let exportData = base64.data(using: .utf8)!

            let tempURL = FileManager.default.temporaryDirectory
                .appendingPathComponent("SecureKit_Export_\(Date().timeIntervalSince1970).skv")
            try exportData.write(to: tempURL)
            return tempURL
        } catch {
            showStatusMessage("Export failed: \(error.localizedDescription)")
            return nil
        }
    }

    func importVault(from url: URL, into vaultVM: VaultViewModel) {
        do {
            let data = try Data(contentsOf: url)
            guard let base64String = String(data: data, encoding: .utf8),
                  let encrypted = Data(base64Encoded: base64String) else {
                showStatusMessage("Invalid file format")
                return
            }

            let decrypted = try crypto.decrypt(data: encrypted, password: importPassword)
            guard let imports = try? JSONDecoder().decode([EntryCodableExport].self, from: decrypted) else {
                showStatusMessage("Failed to parse vault data")
                return
            }

            var count = 0
            for item in imports {
                if let entry = item.toVaultEntry() {
                    vaultVM.addEntry(entry)
                    count += 1
                }
            }

            showStatusMessage("Successfully imported \(count) entries")
        } catch {
            showStatusMessage("Import failed: wrong password or corrupted file")
        }
    }

    func eraseAllData() {
        storage.eraseAllData()
        showStatusMessage("All data has been erased")
    }

    private func showStatusMessage(_ message: String) {
        statusMessage = message
        showStatus = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [weak self] in
            self?.showStatus = false
        }
    }
}

private struct EntryCodableExport: Codable {
    let type: EntryType
    let data: Data
    let password: String?

    init(entry: VaultEntry, storage: VaultStorageService) {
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
        self.password = storage.loadPassword(for: entry.id)
    }

    func toVaultEntry() -> VaultEntry? {
        let decoder = JSONDecoder()
        switch type {
        case .login: return try? decoder.decode(LoginEntry.self, from: data)
        case .card: return try? decoder.decode(CardEntry.self, from: data)
        case .identity: return try? decoder.decode(IdentityEntry.self, from: data)
        case .secureNote: return try? decoder.decode(SecureNoteEntry.self, from: data)
        }
    }
}
