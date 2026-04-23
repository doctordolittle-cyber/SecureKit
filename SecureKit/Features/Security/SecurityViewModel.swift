import Foundation
import Combine

struct SecurityIssue: Identifiable {
    let id = UUID()
    let entryID: UUID
    let title: String
    let description: String
    let severity: IssueSeverity
    let entryTitle: String

    enum IssueSeverity: Int, Comparable {
        case breached = 0
        case weak = 1
        case reused = 2
        case old = 3

        static func < (lhs: IssueSeverity, rhs: IssueSeverity) -> Bool {
            lhs.rawValue < rhs.rawValue
        }

        var iconName: String {
            switch self {
            case .breached: return "shield.lefthalf.filled.trianglebadge.exclamationmark"
            case .weak: return "exclamationmark.shield.fill"
            case .reused: return "doc.on.doc.fill"
            case .old: return "clock.fill"
            }
        }

        var colorName: String {
            switch self {
            case .breached: return "breached"
            case .weak: return "weakPassword"
            case .reused: return "mediumPassword"
            case .old: return "mediumPassword"
            }
        }
    }
}

final class SecurityViewModel: ObservableObject {
    @Published var auditResult: SecurityAuditResult = .empty
    @Published var issues: [SecurityIssue] = []
    @Published var isAuditing: Bool = false
    @Published var scoreTrend: Int = 0
    @Published var weakCount: Int = 0
    @Published var reusedCount: Int = 0
    @Published var breachedCount: Int = 0
    @Published var strongCount: Int = 0

    private var cancellables = Set<AnyCancellable>()
    private let breachService: BreachCheckService
    private let storage: VaultStorageService

    init(
        breachService: BreachCheckService = .shared,
        storage: VaultStorageService = .shared
    ) {
        self.breachService = breachService
        self.storage = storage
        loadAuditResult()
    }

    private func loadAuditResult() {
        if let data = UserDefaults.standard.data(forKey: "security_audit"),
           let result = try? JSONDecoder().decode(SecurityAuditResult.self, from: data) {
            let previousScore = auditResult.score
            auditResult = result
            weakCount = result.weakPasswords
            reusedCount = result.reusedPasswords
            breachedCount = result.breachedPasswords
            strongCount = result.strongPasswords
            scoreTrend = result.score - previousScore
        }
    }

    func runAudit(entries: [VaultEntry]) {
        isAuditing = true
        issues.removeAll()

        let logins = entries.compactMap { $0 as? LoginEntry }
        var weak = 0
        var reused = 0
        var breached = 0
        var strong = 0
        var foundIssues: [SecurityIssue] = []

        let passwordCounts = Dictionary(grouping: logins, by: \.password)
            .mapValues { $0.count }

        for login in logins {
            let result = PasswordStrength.calculate(from: login.password)
            login.passwordStrength = result.score

            if result.strength == .weak {
                weak += 1
                foundIssues.append(SecurityIssue(
                    entryID: login.id,
                    title: "Weak Password on \(login.title)",
                    description: "Password is only \(login.password.count) characters and may be missing complexity requirements.",
                    severity: .weak,
                    entryTitle: login.title
                ))
            } else if result.strength == .strong {
                strong += 1
            }

            if (passwordCounts[login.password] ?? 0) > 1 {
                reused += 1
                foundIssues.append(SecurityIssue(
                    entryID: login.id,
                    title: "Reused Password on \(login.title)",
                    description: "This password is used on \((passwordCounts[login.password] ?? 0) - 1) other site(s).",
                    severity: .reused,
                    entryTitle: login.title
                ))
            }

            let daysSinceChange = Calendar.current.dateComponents([.day], from: login.lastPasswordChange, to: Date()).day ?? 0
            if daysSinceChange > 365 {
                foundIssues.append(SecurityIssue(
                    entryID: login.id,
                    title: "Old Password on \(login.title)",
                    description: "Password hasn't been changed in over a year.",
                    severity: .old,
                    entryTitle: login.title
                ))
            }
        }

        checkBreaches(logins: logins) { [weak self] breachedEntries in
            guard let self else { return }
            breached = breachedEntries.count
            for login in breachedEntries {
                login.isBreached = true
                foundIssues.append(SecurityIssue(
                    entryID: login.id,
                    title: "Breached Password on \(login.title)",
                    description: "This password was found in \(login.breachCount ?? 0) data breach(es)!",
                    severity: .breached,
                    entryTitle: login.title
                ))
            }

            let total = logins.count
            let score = self.calculateScore(total: total, weak: weak, reused: reused, breached: breached, strong: strong)

            let result = SecurityAuditResult(
                totalEntries: total,
                weakPasswords: weak,
                reusedPasswords: reused,
                breachedPasswords: breached,
                strongPasswords: strong,
                score: score,
                lastAuditDate: Date()
            )

            let previousScore = self.auditResult.score
            self.auditResult = result
            self.weakCount = weak
            self.reusedCount = reused
            self.breachedCount = breached
            self.strongCount = strong
            self.scoreTrend = result.score - previousScore
            self.issues = foundIssues.sorted { $0.severity < $1.severity }
            self.isAuditing = false

            self.storage.saveEntries(entries)
            if let data = try? JSONEncoder().encode(result) {
                UserDefaults.standard.set(data, forKey: "security_audit")
            }
        }
    }

    private func checkBreaches(logins: [LoginEntry], completion: @escaping ([LoginEntry]) -> Void) {
        var breachedEntries: [LoginEntry] = []
        let group = DispatchGroup()

        for login in logins {
            group.enter()
            breachService.checkPassword(login.password)
                .sink(receiveCompletion: { _ in
                    group.leave()
                }, receiveValue: { result in
                    if result.isBreached {
                        login.isBreached = true
                        login.breachCount = result.count
                        breachedEntries.append(login)
                    } else {
                        login.isBreached = false
                        login.breachCount = 0
                    }
                })
                .store(in: &cancellables)
        }

        group.notify(queue: .main) {
            completion(breachedEntries)
        }
    }

    private func calculateScore(total: Int, weak: Int, reused: Int, breached: Int, strong: Int) -> Int {
        guard total > 0 else { return 100 }
        let baseScore = Double(strong) / Double(total) * 60
        let weakPenalty = Double(weak) / Double(total) * 20
        let reusedPenalty = Double(reused) / Double(total) * 10
        let breachedPenalty = Double(breached) / Double(total) * 30
        let score = baseScore + 40 - weakPenalty - reusedPenalty - breachedPenalty
        return max(0, min(100, Int(score)))
    }
}
