import Foundation
import Observation
import FallacyContent
import FallacyUI

/// Untimed drill on one fallacy — no timer, no score, nothing recorded in
/// Stats. Deliberately separate from QuizViewModel so the arcade loop stays
/// untouched. Completing every question marks the fallacy done in LearnProgress.
@MainActor @Observable
final class PracticeViewModel {
    let fallacy: Fallacy

    private(set) var questions: [Question] = []
    private(set) var index = 0
    private(set) var selectedIndex: Int?
    private(set) var correctCount = 0
    private(set) var misses: [Question] = []

    init(fallacy: Fallacy) {
        self.fallacy = fallacy
    }

    var revealed: Bool { selectedIndex != nil }
    var finished: Bool { !questions.isEmpty && index >= questions.count }

    var current: Question? {
        questions.indices.contains(index) ? questions[index] : nil
    }

    var lastCorrect: Bool {
        guard let current, let selectedIndex else { return false }
        return current.options[selectedIndex].correct
    }

    func startIfNeeded() {
        guard questions.isEmpty else { return }
        questions = (try? QuestionBank.drill(fallacyId: fallacy.id)) ?? []
    }

    func select(_ optionIndex: Int) {
        guard selectedIndex == nil, let current else { return }
        selectedIndex = optionIndex
        if current.options[optionIndex].correct {
            correctCount += 1
        } else {
            misses.append(current)
        }
    }

    func advance() {
        selectedIndex = nil
        index += 1
        if finished {
            LearnProgress.markFallacyComplete(fallacy.id)
        }
    }

    func optionPhase(at optionIndex: Int, in question: Question) -> OptionButton.Phase {
        guard revealed else { return .idle }
        if question.options[optionIndex].correct { return .correct }
        if selectedIndex == optionIndex { return .wrongPick }
        return .dimmed
    }
}
