import Foundation

/// Local-only Learn-tab progress: which fallacies have been drilled and which
/// Foundations lessons have been read.
/// ponytail: UserDefaults JSON blob, same pattern as Stats — move to SwiftData when V1 adds mastery + the review queue.
enum LearnProgress {
    private static let fallaciesKey = "learnProgress.completedFallacies.v1"
    private static let foundationsKey = "learnProgress.completedFoundations.v1"

    static func completedFallacyIDs() -> Set<String> {
        stringSet(forKey: fallaciesKey)
    }

    static func markFallacyComplete(_ id: String) {
        insert(id, forKey: fallaciesKey)
    }

    static func completedFoundationIDs() -> Set<String> {
        stringSet(forKey: foundationsKey)
    }

    static func markFoundationComplete(_ id: String) {
        insert(id, forKey: foundationsKey)
    }

    private static func stringSet(forKey key: String) -> Set<String> {
        guard let data = UserDefaults.standard.data(forKey: key),
              let ids = try? JSONDecoder().decode(Set<String>.self, from: data)
        else { return [] }
        return ids
    }

    private static func insert(_ id: String, forKey key: String) {
        var ids = stringSet(forKey: key)
        guard ids.insert(id).inserted, let data = try? JSONEncoder().encode(ids) else { return }
        UserDefaults.standard.set(data, forKey: key)
    }
}
