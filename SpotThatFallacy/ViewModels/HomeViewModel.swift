import Foundation
import Observation
import FallacyContent

@MainActor @Observable
final class HomeViewModel {
    private(set) var categories: [String] = (try? QuestionBank.categories()) ?? []
    private(set) var stats: [String: CategoryStats] = [:]

    var bestStreak: Int {
        stats.values.map(\.bestStreak).max() ?? 0
    }

    /// Deep link for headless demos/tests: launch with `-autoplayCategory "<name>"`
    /// (simctl passes `-key value` args straight into UserDefaults for that launch).
    let autoplayCategory = UserDefaults.standard.string(forKey: "autoplayCategory")

    func refresh() {
        stats = Stats.all()
    }
}
