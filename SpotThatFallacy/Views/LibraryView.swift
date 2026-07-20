import SwiftUI
import FallacyContent
import FallacyUI

/// LIBRARY tab root: the searchable Fallacy-Dex, grouped by track.
struct LibraryView: View {
    private static let trackInfo: [(code: String, name: String, color: Color)] = [
        ("A", "Informal fallacies", Arcade.lime),
        ("C", "Cognitive biases", Arcade.purple),
        ("D", "Persuasion & rhetoric", Arcade.orange),
    ]

    @State private var vm: LibraryViewModel
    @State private var path: [Fallacy]

    init() {
        let vm = LibraryViewModel()
        _vm = State(initialValue: vm)
        _path = State(initialValue: vm.deepLinkFallacy.map { [$0] } ?? [])
    }

    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Library")
                        .font(Arcade.heading(.largeTitle))
                        .foregroundStyle(Arcade.ink)
                        .padding(.top, 12)

                    Text("\(vm.fallacies.count) entries logged. Read the pattern, then drill it.")
                        .font(.footnote)
                        .foregroundStyle(Arcade.dim)

                    searchField

                    if vm.fallacies.isEmpty {
                        Text("LIBRARY DATA MISSING — clean build folder (⇧⌘K) and run again")
                            .font(.footnote)
                            .foregroundStyle(Arcade.danger)
                            .padding(14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .arcadePanel(Arcade.danger)
                    }

                    ForEach(Self.trackInfo, id: \.code) { track in
                        let entries = vm.entries(forTrack: track.code)
                        if !entries.isEmpty {
                            Text(track.name.uppercased())
                                .font(Arcade.heading(.subheadline))
                                .foregroundStyle(track.color)
                                .padding(.top, 8)
                            ForEach(entries) { fallacy in
                                NavigationLink(value: fallacy) {
                                    LibraryRow(fallacy: fallacy, color: track.color)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding(20)
            }
            .background(Arcade.bg.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: Fallacy.self) { fallacy in
                FallacyDetailView(fallacy: fallacy)
            }
        }
    }

    private var searchField: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Arcade.dim)
            TextField("Search", text: $vm.searchText)
                .font(.footnote)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .foregroundStyle(Arcade.ink)
        }
        .padding(10)
        .arcadePanel(Arcade.dim.opacity(0.5), fill: Arcade.surface)
    }
}

private struct LibraryRow: View {
    let fallacy: Fallacy
    let color: Color

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 5) {
                Text(fallacy.name)
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(Arcade.ink)
                Text(fallacy.shortDefinition)
                    .font(.caption)
                    .foregroundStyle(Arcade.dim)
                    .lineLimit(2)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(color)
        }
        .padding(14)
        .arcadePanel(color, fill: Arcade.surface)
    }
}

#Preview {
    LibraryView()
        .preferredColorScheme(.dark)
        .tint(Arcade.lime)
}
