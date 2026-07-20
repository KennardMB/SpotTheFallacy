import SwiftUI
import FallacyUI

/// One static Foundations concept screen — read it, mark it done.
struct FoundationLessonView: View {
    let title: String
    let lessonText: String
    let onComplete: () -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var completed = false

    init(title: String, body: String, onComplete: @escaping () -> Void) {
        self.title = title
        self.lessonText = body
        self.onComplete = onComplete
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text(title)
                    .font(Arcade.heading(.title))
                    .foregroundStyle(Arcade.ink)
                    .padding(.top, 12)
                Text(lessonText)
                    .font(.body)
                    .foregroundStyle(Arcade.ink)
                    .lineSpacing(4)
                Button("Got it") {
                    complete()
                }
                .buttonStyle(.arcade(Arcade.lime))
                .padding(.top, 8)
            }
            .padding(20)
        }
        .scrollIndicators(.hidden)
        .background(Arcade.bg.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .tabBar)
        .onDisappear {
            // Reading it counts, even if they just tap Back.
            complete()
        }
    }

    private func complete() {
        guard !completed else { return }
        completed = true
        onComplete()
        dismiss()
    }
}
