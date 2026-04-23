import Foundation

struct GeneratorHistory: Codable, Identifiable, Hashable {
    let id: UUID
    let password: String
    let generatedAt: Date
    let length: Int
    let settings: GeneratorSettings

    init(
        id: UUID = UUID(),
        password: String,
        generatedAt: Date = Date(),
        length: Int,
        settings: GeneratorSettings
    ) {
        self.id = id
        self.password = password
        self.generatedAt = generatedAt
        self.length = length
        self.settings = settings
    }
}
