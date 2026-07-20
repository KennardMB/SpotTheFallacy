import SwiftUI
import FallacyContent
import FallacyUI

/// Round summary (PRD §13): score, streak, accuracy, review your misses.
struct SummaryView: View {
    let vm: QuizViewModel
    @Environment(\.dismiss) private var dismiss

    private var cleared: Bool {
        !vm.questions.isEmpty && Double(vm.correctCount) / Double(vm.questions.count) >= 0.5
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                VStack(spacing: 6) {
                    Text(cleared ? "Round clear!" : "Game over")
                        .font(Arcade.heading(.title))
                        .foregroundStyle(cleared ? Arcade.lime : Arcade.danger)
                    Text(vm.category)
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Arcade.dim)
                }
                .padding(.top, 24)

                HStack(spacing: 12) {
                    statTile("Score", value: "\(vm.score)", color: Arcade.lime)
                    statTile("Streak", value: "x\(vm.bestStreak)", color: Arcade.purple)
                    statTile("Hit rate", value: accuracy, color: Arcade.orange)
                }

                if !vm.misses.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Review your misses")
                            .font(Arcade.heading(.subheadline))
                            .foregroundStyle(Arcade.ink)
                        ForEach(vm.misses) { question in
                            MissRow(question: question)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 8)
                }

                Button("Play again") {
                    vm.restart()
                }
                .buttonStyle(.arcade(Arcade.lime))
                .padding(.top, 8)

                Button("Exit to menu") {
                    dismiss()
                }
                .buttonStyle(.arcade(Arcade.dim, kind: .outlined))
            }
            .padding(20)
        }
        .background(Arcade.bg.ignoresSafeArea())
        .navigationBarBackButtonHidden()
    }

    private var accuracy: String {
        guard !vm.questions.isEmpty else { return "—" }
        let percent = Int((Double(vm.correctCount) / Double(vm.questions.count) * 100).rounded())
        return "\(percent)%"
    }

    private func statTile(_ title: String, value: String, color: Color) -> some View {
        VStack(spacing: 6) {
            Text(value)
                .font(Arcade.heading(.title3))
                .foregroundStyle(color)
            Text(title)
                .font(.caption2.weight(.semibold))
                .foregroundStyle(Arcade.dim)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .arcadePanel(color, fill: Arcade.surface)
    }
}
