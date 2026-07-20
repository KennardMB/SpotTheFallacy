import Foundation

struct CategoryStats: Codable {
    var bestScore = 0
    var answered = 0
    var correct = 0
    var bestStreak = 0
}

/// Local-only progress (PRD roadmap: MVP has no accounts).
/// ponytail: UserDefaults JSON blob — move to SwiftData when V1 adds mastery + the review queue.
enum Stats {
    private static let key = "categoryStats.v1"

    static func all() -> [String: CategoryStats] {
        guard let data = UserDefaults.standard.data(forKey: key),
              let stats = try? JSONDecoder().decode([String: CategoryStats].self, from: data)
        else { return [:] }
        return stats
    }

    static func record(category: String, score: Int, answered: Int, correct: Int, streak: Int) {
        var stats = all()
        var entry = stats[category, default: CategoryStats()]
        entry.bestScore = max(entry.bestScore, score)
        entry.answered += answered
        entry.correct += correct
        entry.bestStreak = max(entry.bestStreak, streak)
        stats[category] = entry
        if let data = try? JSONEncoder().encode(stats) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
}
