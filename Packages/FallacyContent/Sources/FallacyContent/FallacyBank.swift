import Foundation

public enum FallacyBank {
    /// Every Fallacy-Dex entry, in authored order.
    public static func all() throws -> [Fallacy] {
        guard let url = Bundle.module.url(forResource: "fallacies", withExtension: "json") else {
            throw CocoaError(.fileNoSuchFile)
        }
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode([Fallacy].self, from: Data(contentsOf: url))
    }
}
