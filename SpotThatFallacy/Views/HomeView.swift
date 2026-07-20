import SwiftUI
import FallacyContent
import FallacyUI

struct HomeView: View {
    @State private var vm: HomeViewModel
    @State private var path: [String]

    init() {
        let vm = HomeViewModel()
        _vm = State(initialValue: vm)
        _path = State(initialValue: vm.autoplayCategory.map { [$0] } ?? [])
    }

    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HStack(alignment: .firstTextBaseline) {
                        Text("Spot That Fallacy!")
                            .font(Arcade.heading(.title))
                            .foregroundStyle(Arcade.ink)
                        Spacer()
                        Text("Streak \(vm.bestStreak)")
                            .font(.footnote.weight(.bold))
                            .foregroundStyle(Arcade.onAccent)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .arcadePill(Arcade.lime, filled: true)
                    }
                    .padding(.top, 12)

                    Text("Train yourself to spot bad arguments — and good ones that only sound bad.")
                        .font(.footnote)
                        .foregroundStyle(Arcade.dim)

                    if vm.categories.isEmpty {
                        Text("QUESTION DATA MISSING — clean build folder (⇧⌘K) and run again")
                            .font(.footnote)
                            .foregroundStyle(Arcade.danger)
                            .padding(14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .arcadePanel(Arcade.danger)
                    }

                    LazyVGrid(columns: [GridItem(.flexible(), spacing: 10), GridItem(.flexible())], spacing: 10) {
                        ForEach(Array(vm.categories.enumerated()), id: \.element) { index, category in
                            NavigationLink(value: category) {
                                CategoryTile(category: category, stats: vm.stats[category], color: Arcade.accent(forIndex: index))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(20)
            }
            .background(Arcade.bg.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: String.self) { category in
                QuizView(category: category)
            }
            .onAppear { vm.refresh() }
        }
    }
}

private struct CategoryTile: View {
    let category: String
    let stats: CategoryStats?
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 26) {
            Text(category)
                .font(Arcade.heading(.subheadline))
                .foregroundStyle(Arcade.onAccent)
                .multilineTextAlignment(.leading)
            Text(subtitle)
                .font(.caption2.weight(.semibold))
                .foregroundStyle(Arcade.onAccent.opacity(0.75))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .arcadeTile(color)
    }

    private var subtitle: String {
        guard let stats, stats.answered > 0 else { return "Not played yet" }
        let percent = Int((Double(stats.correct) / Double(stats.answered) * 100).rounded())
        return "Best \(stats.bestScore) · \(percent)% hit"
    }
}

#Preview {
    HomeView()
        .preferredColorScheme(.dark)
        .tint(Arcade.lime)
}
