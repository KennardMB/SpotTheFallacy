import SwiftUI
import FallacyContent
import FallacyUI

/// Untimed drill on one fallacy — no timer, no score, nothing recorded in
/// Stats. Finishing marks the fallacy complete on the Learn path.
struct PracticeView: View {
    @State private var vm: PracticeViewModel
    @Environment(\.dismiss) private var dismiss

    init(fallacy: Fallacy) {
        _vm = State(initialValue: PracticeViewModel(fallacy: fallacy))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                if vm.finished {
                    recap
                } else if let question = vm.current {
                    practice(question)
                } else {
                    ProgressView()
                }
            }
            .padding()
            .animation(.spring(duration: 0.35), value: vm.revealed)
            .animation(.spring(duration: 0.35), value: vm.index)
        }
        .scrollIndicators(.hidden)
        .background(Arcade.bg.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .tabBar)
        .onAppear { vm.startIfNeeded() }
        .sensoryFeedback(trigger: vm.selectedIndex) { _, newSelection in
            guard newSelection != nil else { return nil }
            return vm.lastCorrect ? .success : .error
        }
    }

    private func practice(_ question: Question) -> some View {
        VStack(spacing: 16) {
            HStack {
                Text("PRACTICE · \(vm.fallacy.name)")
                    .font(.caption2.weight(.bold))
                    .lineLimit(1)
                    .foregroundStyle(Arcade.purple)
                Spacer()
                Text("\(vm.index + 1)/\(vm.questions.count)")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Arcade.dim)
            }

            QuizCard(question: question)

            LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible())], spacing: 12) {
                ForEach(question.options.indices, id: \.self) { optionIndex in
                    OptionButton(
                        label: question.options[optionIndex].label,
                        slot: optionIndex,
                        phase: vm.optionPhase(at: optionIndex, in: question)
                    ) {
                        vm.select(optionIndex)
                    }
                }
            }

            if vm.revealed {
                FeedbackPanel(
                    question: question,
                    result: vm.lastCorrect ? .correct(points: nil) : .wrong,
                    isLastQuestion: vm.index == vm.questions.count - 1
                ) {
                    vm.advance()
                }
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
    }

    private var recap: some View {
        VStack(spacing: 16) {
            Text("Drill complete")
                .font(Arcade.heading(.title2))
                .foregroundStyle(Arcade.lime)
                .padding(.top, 24)
            Text("\(vm.correctCount)/\(vm.questions.count) correct")
                .font(Arcade.heading(.headline))
                .foregroundStyle(Arcade.ink)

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

            Button("Done") {
                dismiss()
            }
            .buttonStyle(.arcade(Arcade.lime))
            .padding(.top, 8)
        }
    }
}
