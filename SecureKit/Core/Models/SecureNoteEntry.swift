import Foundation

final class SecureNoteEntry: VaultEntry {
    var note: String

    enum CodingKeys: String, CodingKey {
        case note
    }

    init(
        id: UUID = UUID(),
        title: String,
        note: String,
        category: String? = nil,
        isFavorite: Bool = false
    ) {
        self.note = note
        super.init(
            id: id,
            type: .secureNote,
            title: title,
            category: category,
            isFavorite: isFavorite
        )
    }

    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        note = try container.decode(String.self, forKey: .note)
        try super.init(from: decoder)
    }

    override func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(note, forKey: .note)
        try super.encode(to: encoder)
    }
}
