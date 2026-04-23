import Foundation

final class CardEntry: VaultEntry {
    var cardholderName: String
    var cardNumber: String
    var expiryMonth: Int
    var expiryYear: Int
    var cvv: String
    var pin: String?
    var notes: String?

    enum CodingKeys: String, CodingKey {
        case cardholderName, cardNumber, expiryMonth, expiryYear
        case cvv, pin, notes
    }

    init(
        id: UUID = UUID(),
        title: String,
        cardholderName: String,
        cardNumber: String,
        expiryMonth: Int,
        expiryYear: Int,
        cvv: String,
        pin: String? = nil,
        notes: String? = nil,
        category: String? = nil,
        isFavorite: Bool = false
    ) {
        self.cardholderName = cardholderName
        self.cardNumber = cardNumber
        self.expiryMonth = expiryMonth
        self.expiryYear = expiryYear
        self.cvv = cvv
        self.pin = pin
        self.notes = notes
        super.init(
            id: id,
            type: .card,
            title: title,
            category: category,
            isFavorite: isFavorite
        )
    }

    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        cardholderName = try container.decode(String.self, forKey: .cardholderName)
        cardNumber = try container.decode(String.self, forKey: .cardNumber)
        expiryMonth = try container.decode(Int.self, forKey: .expiryMonth)
        expiryYear = try container.decode(Int.self, forKey: .expiryYear)
        cvv = try container.decode(String.self, forKey: .cvv)
        pin = try container.decodeIfPresent(String.self, forKey: .pin)
        notes = try container.decodeIfPresent(String.self, forKey: .notes)
        try super.init(from: decoder)
    }

    override func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(cardholderName, forKey: .cardholderName)
        try container.encode(cardNumber, forKey: .cardNumber)
        try container.encode(expiryMonth, forKey: .expiryMonth)
        try container.encode(expiryYear, forKey: .expiryYear)
        try container.encode(cvv, forKey: .cvv)
        try container.encodeIfPresent(pin, forKey: .pin)
        try container.encodeIfPresent(notes, forKey: .notes)
        try super.encode(to: encoder)
    }
}
