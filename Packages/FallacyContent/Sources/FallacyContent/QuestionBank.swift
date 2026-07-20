import Foundation

public enum QuestionBank {
    /// Every authored question, in file order.
    public static func all() throws -> [Question] {
        guard let url = Bundle.module.url(forResource: "questions", withExtension: "json") else {
            throw CocoaError(.fileNoSuchFile)
        }
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode([Question].self, from: Data(contentsOf: url))
    }

    /// Categories in authored order.
    public static func categories() throws -> [String] {
        var seen = Set<String>()
        return try all().compactMap { seen.insert($0.category).inserted ? $0.category : nil }
    }

    /// A playable round: one category, easiest tiers first (the weakened-dose
    /// inoculation ladder, PRD §5.1), shuffled within tier, answer order randomized.
    public static func round(category: String, length: Int = 10) throws -> [Question] {
        try all()
            .filter { $0.category == category }
            .shuffled()
            .prefix(length)
            .sorted { $0.tier < $1.tier }
            .map { $0.shufflingOptions() }
    }

    /// An untimed drill: every question for one fallacy, easiest tiers first.
    public static func drill(fallacyId: String) throws -> [Question] {
        try all()
            .filter { $0.fallacyId == fallacyId }
            .shuffled()
            .sorted { $0.tier < $1.tier }
            .map { $0.shufflingOptions() }
    }
}
