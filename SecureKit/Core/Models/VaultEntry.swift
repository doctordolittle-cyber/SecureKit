import Foundation

class VaultEntry: Codable, Identifiable {
    let id: UUID
    var type: EntryType
    var title: String
    var createdAt: Date
    var modifiedAt: Date
    var category: String?
    var isFavorite: Bool

    init(
        id: UUID = UUID(),
        type: EntryType,
        title: String,
        createdAt: Date = Date(),
        modifiedAt: Date = Date(),
        category: String? = nil,
        isFavorite: Bool = false
    ) {
        self.id = id
        self.type = type
        self.title = title
        self.createdAt = createdAt
        self.modifiedAt = modifiedAt
        self.category = category
        self.isFavorite = isFavorite
    }
}
