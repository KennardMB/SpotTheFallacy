import Foundation
import Observation
import FallacyContent

/// LEARN tab root's little sibling: the searchable Fallacy-Dex, grouped by track.
@MainActor @Observable
final class LibraryViewModel {
    private(set) var fallacies: [Fallacy] = (try? FallacyBank.all()) ?? []
    var searchText = ""

    /// Deep link: `-openFallacy <id>` pushes that entry on launch.
    var deepLinkFallacy: Fallacy? {
        UserDefaults.standard.string(forKey: "openFallacy").flatMap { id in fallacies.first { $0.id == id } }
    }

    var filtered: [Fallacy] {
        guard !searchText.isEmpty else { return fallacies }
        return fallacies.filter {
            $0.name.localizedCaseInsensitiveContains(searchText)
                || $0.shortDefinition.localizedCaseInsensitiveContains(searchText)
        }
    }

    func entries(forTrack track: String) -> [Fallacy] {
        filtered.filter { $0.track == track }
    }
}
