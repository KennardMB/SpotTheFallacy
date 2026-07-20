import SwiftUI
import FallacyContent
import FallacyUI

/// One Fallacy-Dex entry: learn the pattern, then drill it.
struct FallacyDetailView: View {
    private static let trackNames = [
        "A": "Informal fallacy",
        "C": "Cognitive bias",
        "D": "Persuasion & rhetoric",
    ]
    private static let trackColors: [String: Color] = [
        "A": Arcade.lime,
        "C": Arcade.purple,
        "D": Arcade.orange,
    ]

    let fallacy: Fallacy
    private let drillCount: Int

    init(fallacy: Fallacy) {
        self.fallacy = fallacy
        drillCount = (try? QuestionBank.drill(fallacyId: fallacy.id).count) ?? 0
    }

    private var trackColor: Color { Self.trackColors[fallacy.track, default: Arcade.lime] }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(fallacy.name)
                        .font(Arcade.heading(.title2))
                        .foregroundStyle(Arcade.ink)
                    Text(Self.trackNames[fallacy.track, default: "Fallacy"])
                        .font(.caption.weight(.bold))
                        .foregroundStyle(trackColor)
                }
                .padding(.top, 8)

                section("What it is", text: fallacy.shortDefinition, color: Arcade.lime)
                section("How to spot it", text: fallacy.howToSpot, color: Arcade.purple)
                section("Example", text: "“\(fallacy.example)”", color: Arcade.orange)
                section("Not a fallacy when…", text: fallacy.notAFallacyWhen, color: Arcade.pink)
                section("The theory", text: fallacy.theoryBlurb, color: Arcade.dim)

                if drillCount > 0 {
                    NavigationLink {
                        PracticeView(fallacy: fallacy)
                    } label: {
                        Text("Drill this fallacy (\(drillCount))")
                    }
                    .buttonStyle(.arcade(Arcade.lime))
                    .padding(.top, 8)
                }
            }
            .padding(20)
        }
        .scrollIndicators(.hidden)
        .background(Arcade.bg.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .tabBar)
    }

    private func section(_ title: String, text: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title.uppercased())
                .font(.caption2.weight(.heavy))
                .foregroundStyle(color)
            Text(text)
                .font(.subheadline)
                .foregroundStyle(Arcade.ink)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .arcadePanel(color, fill: Arcade.surface)
    }
}
