import SwiftUI
import FallacyUI

@main
struct SpotThatFallacyApp: App {
    enum AppTab {
        case play
        case learn
        case library
    }

    // Deep links for headless demos/tests: `-openFallacy <id>` starts on the
    // LIBRARY tab (LibraryView pushes the matching detail page itself);
    // `-startTab play|learn|library` jumps straight to a tab.
    @State private var selectedTab: AppTab = {
        if UserDefaults.standard.string(forKey: "openFallacy") != nil { return .library }
        switch UserDefaults.standard.string(forKey: "startTab") {
        case "learn": return .learn
        case "library": return .library
        default: return .play
        }
    }()

    var body: some Scene {
        WindowGroup {
            TabView(selection: $selectedTab) {
                HomeView()
                    .tabItem { Label("Play", systemImage: "gamecontroller.fill") }
                    .tag(AppTab.play)
                LearnPathView()
                    .tabItem { Label("Learn", systemImage: "map.fill") }
                    .tag(AppTab.learn)
                LibraryView()
                    .tabItem { Label("Library", systemImage: "book.fill") }
                    .tag(AppTab.library)
            }
            .preferredColorScheme(.dark)
            .tint(Arcade.lime)
        }
    }
}
