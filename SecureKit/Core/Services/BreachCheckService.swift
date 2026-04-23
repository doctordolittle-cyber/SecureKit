import Foundation
import Combine

protocol BreachCheckServiceProtocol {
    func checkPassword(_ password: String) -> AnyPublisher<BreachResult, Error>
}

struct BreachResult {
    let isBreached: Bool
    let count: Int
}

final class BreachCheckService: BreachCheckServiceProtocol {
    static let shared = BreachCheckService()
    private let cryptoService: CryptoServiceProtocol
    private let session: URLSession

    init(
        cryptoService: CryptoServiceProtocol = CryptoService.shared,
        session: URLSession = .shared
    ) {
        self.cryptoService = cryptoService
        self.session = session
    }

    func checkPassword(_ password: String) -> AnyPublisher<BreachResult, Error> {
        let hash = cryptoService.hashSHA1(password)
        let prefix = String(hash.prefix(5))
        let suffix = String(hash.dropFirst(5))

        guard let url = URL(string: "https://api.pwnedpasswords.com/range/\(prefix)") else {
            return Fail(error: URLError(.badURL)).eraseToAnyPublisher()
        }

        return session.dataTaskPublisher(for: url)
            .map(\.data)
            .tryMap { data -> BreachResult in
                guard let response = String(data: data, encoding: .utf8) else {
                    return BreachResult(isBreached: false, count: 0)
                }

                let lines = response.split(separator: "\r\n")
                for line in lines {
                    let parts = line.split(separator: ":")
                    if parts.count == 2, parts[0] == suffix {
                        let count = Int(parts[1]) ?? 0
                        return BreachResult(isBreached: true, count: count)
                    }
                }
                return BreachResult(isBreached: false, count: 0)
            }
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
}
