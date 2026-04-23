import Foundation
import Combine
import SwiftUI

final class VaultViewModel: ObservableObject {
    @Published var entries: [VaultEntry] = []
    @Published var filteredEntries: [VaultEntry] = []
    @Published var searchText: String = ""
    @Published var selectedCategory: VaultCategory = .all
    @Published var selectedEntry: VaultEntry?
    @Published var showAddEntry: Bool = false
    @Published var showEntryDetail: Bool = false
    @Published var toastMessage: String?
    @Published var showToast: Bool = false

    private var cancellables = Set<AnyCancellable>()
    private let storage: VaultStorageService

    init(storage: VaultStorageService = .shared) {
        self.storage = storage
        setupBindings()
        loadEntries()
    }

    private func setupBindings() {
        Publishers.CombineLatest($searchText, $selectedCategory)
            .debounce(for: .milliseconds(150), scheduler: DispatchQueue.main)
            .sink { [weak self] search, category in
                self?.filterEntries(search: search, category: category)
            }
            .store(in: &cancellables)
    }

    private func filterEntries(search: String, category: VaultCategory) {
        var filtered = entries

        if category != .all {
            filtered = filtered.filter { entry in
                switch category {
                case .login: return entry.type == .login
                case .card: return entry.type == .card
                case .identity: return entry.type == .identity
                case .secureNote, .note: return entry.type == .secureNote
                case .all: return true
                }
            }
        }

        if !search.isEmpty {
            filtered = filtered.filter { entry in
                entry.title.localizedCaseInsensitiveContains(search) ||
                (entry as? LoginEntry)?.username?.localizedCaseInsensitiveContains(search) == true ||
                (entry as? LoginEntry)?.url?.localizedCaseInsensitiveContains(search) == true
            }
        }

        filteredEntries = filtered.sorted { $0.modifiedAt > $1.modifiedAt }
    }

    func loadEntries() {
        entries = storage.loadEntries()
        filterEntries(search: searchText, category: selectedCategory)
    }

    func addEntry(_ entry: VaultEntry) {
        if let login = entry as? LoginEntry {
            storage.savePassword(login.password, for: entry.id)
            let result = PasswordStrength.calculate(from: login.password)
            login.passwordStrength = result.score
        }
        if let card = entry as? CardEntry {
            storage.savePassword(card.cvv, for: entry.id)
        }

        entries.append(entry)
        storage.saveEntries(entries)
        filterEntries(search: searchText, category: selectedCategory)
    }

    func updateEntry(_ entry: VaultEntry) {
        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
            entry.modifiedAt = Date()
            entries[index] = entry

            if let login = entry as? LoginEntry {
                storage.savePassword(login.password, for: entry.id)
                let result = PasswordStrength.calculate(from: login.password)
                login.passwordStrength = result.score
            }

            storage.saveEntries(entries)
            filterEntries(search: searchText, category: selectedCategory)
        }
    }

    func deleteEntry(_ entry: VaultEntry) {
        entries.removeAll { $0.id == entry.id }
        storage.deletePassword(for: entry.id)
        storage.saveEntries(entries)
        filterEntries(search: searchText, category: selectedCategory)
    }

    func toggleFavorite(_ entry: VaultEntry) {
        entry.isFavorite.toggle()
        updateEntry(entry)
    }

    func copyToClipboard(_ text: String, label: String) {
        UIPasteboard.general.string = text
        showCopiedToast(label)
    }

    private func showCopiedToast(_ label: String) {
        toastMessage = "\(label) Copied"
        showToast = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            self?.showToast = false
        }
    }

    func faviconURL(for urlString: String?) -> URL? {
        guard let urlString, let url = URL(string: urlString), let host = url.host else { return nil }
        return URL(string: "https://www.google.com/s2/favicons?domain=\(host)&sz=64")
    }

    var loginEntries: [LoginEntry] {
        entries.compactMap { $0 as? LoginEntry }
    }
}
