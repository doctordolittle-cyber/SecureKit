import Foundation

final class IdentityEntry: VaultEntry {
    var fullName: String?
    var email: String?
    var phone: String?
    var address: String?
    var birthday: Date?
    var idNumber: String?
    var notes: String?

    enum CodingKeys: String, CodingKey {
        case fullName, email, phone, address, birthday, idNumber, notes
    }

    init(
        id: UUID = UUID(),
        title: String,
        fullName: String? = nil,
        email: String? = nil,
        phone: String? = nil,
        address: String? = nil,
        birthday: Date? = nil,
        idNumber: String? = nil,
        notes: String? = nil,
        category: String? = nil,
        isFavorite: Bool = false
    ) {
        self.fullName = fullName
        self.email = email
        self.phone = phone
        self.address = address
        self.birthday = birthday
        self.idNumber = idNumber
        self.notes = notes
        super.init(
            id: id,
            type: .identity,
            title: title,
            category: category,
            isFavorite: isFavorite
        )
    }

    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        fullName = try container.decodeIfPresent(String.self, forKey: .fullName)
        email = try container.decodeIfPresent(String.self, forKey: .email)
        phone = try container.decodeIfPresent(String.self, forKey: .phone)
        address = try container.decodeIfPresent(String.self, forKey: .address)
        birthday = try container.decodeIfPresent(Date.self, forKey: .birthday)
        idNumber = try container.decodeIfPresent(String.self, forKey: .idNumber)
        notes = try container.decodeIfPresent(String.self, forKey: .notes)
        try super.init(from: decoder)
    }

    override func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(fullName, forKey: .fullName)
        try container.encodeIfPresent(email, forKey: .email)
        try container.encodeIfPresent(phone, forKey: .phone)
        try container.encodeIfPresent(address, forKey: .address)
        try container.encodeIfPresent(birthday, forKey: .birthday)
        try container.encodeIfPresent(idNumber, forKey: .idNumber)
        try container.encodeIfPresent(notes, forKey: .notes)
        try super.encode(to: encoder)
    }
}
