import Foundation

struct SecurityAuditResult: Codable {
    var totalEntries: Int
    var weakPasswords: Int
    var reusedPasswords: Int
    var breachedPasswords: Int
    var strongPasswords: Int
    var score: Int
    var lastAuditDate: Date

    static let empty = SecurityAuditResult(
        totalEntries: 0,
        weakPasswords: 0,
        reusedPasswords: 0,
        breachedPasswords: 0,
        strongPasswords: 0,
        score: 0,
        lastAuditDate: Date()
    )
}
