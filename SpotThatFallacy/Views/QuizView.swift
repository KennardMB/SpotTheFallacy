import SwiftUI
import FallacyContent
import FallacyUI

/// Core loop screen (PRD §9): back/timer/score header, category kicker,
/// question card, 2×2 option grid, answer-reveal bottom sheet.
struct QuizView: View {
    @State private var vm: QuizViewModel
    @Environment(\.dismiss) private var dismiss

    init(category: String) {
        _vm = State(initialValue: QuizViewModel(category: category))
    }

    var body: some View {
        Group {
            switch vm.phase {
            case .finished:
                SummaryView(vm: vm)
            case .answering, .revealed:
                if let question = vm.current {
                    quiz(question)
                } else {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Arcade.bg.ignoresSafeArea())
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .navigationBar, .tabBar)
        .onAppear { vm.startIfNeeded() }
        .sensoryFeedback(trigger: vm.phase) { _, newPhase in
            guard newPhase == .revealed else { return nil }
            return vm.lastCorrect ? .success : .error
        }
    }

    private func quiz(_ question: Question) -> some View {
        GeometryReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    header
                    Spacer(minLength: 8)
                    VStack(alignment: .leading, spacing: 8) {
                        Text(vm.category.uppercased())
                            .font(.caption2.weight(.bold))
                            .foregroundStyle(categoryColor)
                        QuizCard(question: question)
                    }
                    Spacer(minLength: 8)
                    optionGrid(question)
                }
                .padding()
                .frame(minHeight: proxy.size.height, alignment: .top)
                .animation(.spring(duration: 0.35), value: vm.phase)
            }
            .scrollIndicators(.hidden)
        }
        .background(Arcade.bg.ignoresSafeArea())
        .safeAreaInset(edge: .bottom) {
            if vm.phase == .revealed {
                FeedbackPanel(question: question, result: feedbackResult, isLastQuestion: vm.isLastQuestion) {
                    vm.next()
                }
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
    }

    private var header: some View {
        HStack {
            Button { dismiss() } label: {
                Image(systemName: "chevron.left")
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(Arcade.dim)
            }
            Spacer()
            TimerBar(fraction: vm.remaining, seconds: vm.remainingSeconds)
            Spacer()
            Text("\(vm.score)")
                .font(Arcade.heading(.subheadline))
                .foregroundStyle(Arcade.ink)
        }
    }

    private var categoryColor: Color {
        Arcade.accent(forIndex: vm.allCategories.firstIndex(of: vm.category) ?? 0)
    }

    private func optionGrid(_ question: Question) -> some View {
        LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible())], spacing: 12) {
            ForEach(question.options.indices, id: \.self) { index in
                OptionButton(
                    label: question.options[index].label,
                    slot: index,
                    phase: optionPhase(at: index, in: question)
                ) {
                    vm.select(index)
                }
            }
        }
    }

    private func optionPhase(at index: Int, in question: Question) -> OptionButton.Phase {
        guard vm.phase == .revealed else { return .idle }
        if question.options[index].correct { return .correct }
        if vm.selectedIndex == index { return .wrongPick }
        return .dimmed
    }

    private var feedbackResult: FeedbackPanel.Result {
        if vm.lastCorrect {
            .correct(points: vm.lastPoints)
        } else if vm.selectedIndex == nil {
            .timedOut
        } else {
            .wrong
        }
    }
}

#Preview {
    NavigationStack {
        QuizView(category: "Public speeches and news")
    }
    .preferredColorScheme(.dark)
    .tint(Arcade.lime)
}
