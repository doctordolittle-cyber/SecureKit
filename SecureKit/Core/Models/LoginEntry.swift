import Foundation

final class LoginEntry: VaultEntry {
    var url: String?
    var username: String?
    var password: String
    var notes: String?
    var passwordStrength: Int
    var isBreached: Bool
    var breachCount: Int?
    var lastPasswordChange: Date

    enum CodingKeys: String, CodingKey {
        case url, username, password, notes, passwordStrength
        case isBreached, breachCount, lastPasswordChange
    }

    init(
        id: UUID = UUID(),
        title: String,
        url: String? = nil,
        username: String? = nil,
        password: String,
        notes: String? = nil,
        category: String? = nil,
        isFavorite: Bool = false,
        passwordStrength: Int = 0,
        isBreached: Bool = false,
        breachCount: Int? = nil,
        lastPasswordChange: Date = Date()
    ) {
        self.url = url
        self.username = username
        self.password = password
        self.notes = notes
        self.passwordStrength = passwordStrength
        self.isBreached = isBreached
        self.breachCount = breachCount
        self.lastPasswordChange = lastPasswordChange
        super.init(
            id: id,
            type: .login,
            title: title,
            category: category,
            isFavorite: isFavorite
        )
    }

    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        url = try container.decodeIfPresent(String.self, forKey: .url)
        username = try container.decodeIfPresent(String.self, forKey: .username)
        password = try container.decode(String.self, forKey: .password)
        notes = try container.decodeIfPresent(String.self, forKey: .notes)
        passwordStrength = try container.decode(Int.self, forKey: .passwordStrength)
        isBreached = try container.decode(Bool.self, forKey: .isBreached)
        breachCount = try container.decodeIfPresent(Int.self, forKey: .breachCount)
        lastPasswordChange = try container.decode(Date.self, forKey: .lastPasswordChange)
        try super.init(from: decoder)
    }

    override func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(url, forKey: .url)
        try container.encodeIfPresent(username, forKey: .username)
        try container.encode(password, forKey: .password)
        try container.encodeIfPresent(notes, forKey: .notes)
        try container.encode(passwordStrength, forKey: .passwordStrength)
        try container.encode(isBreached, forKey: .isBreached)
        try container.encodeIfPresent(breachCount, forKey: .breachCount)
        try container.encode(lastPasswordChange, forKey: .lastPasswordChange)
        try super.encode(to: encoder)
    }
}
