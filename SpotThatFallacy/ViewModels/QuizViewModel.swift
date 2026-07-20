import Foundation
import Observation
import FallacyContent

@MainActor @Observable
final class QuizViewModel {
    enum Phase {
        case answering
        case revealed
        case finished
    }

    static let secondsPerQuestion: TimeInterval = 15

    let category: String
    let allCategories = (try? QuestionBank.categories()) ?? []

    private(set) var questions: [Question] = []
    private(set) var index = 0
    private(set) var score = 0
    private(set) var streak = 0
    private(set) var bestStreak = 0
    private(set) var correctCount = 0
    private(set) var remaining: Double = 1
    private(set) var phase: Phase = .answering
    private(set) var selectedIndex: Int?
    private(set) var lastCorrect = false
    private(set) var lastPoints = 0
    private(set) var misses: [Question] = []

    private var deadline = Date.distantFuture
    private var tickTask: Task<Void, Never>?
    private var started = false

    init(category: String) {
        self.category = category
    }

    // No deinit needed: the tick task holds self weakly and exits on its
    // next 50 ms tick once the view model deallocates.

    var current: Question? {
        questions.indices.contains(index) ? questions[index] : nil
    }

    var isLastQuestion: Bool {
        index == questions.count - 1
    }

    var remainingSeconds: Int {
        Int((remaining * Self.secondsPerQuestion).rounded())
    }

    func startIfNeeded() {
        guard !started else { return }
        started = true
        questions = (try? QuestionBank.round(category: category)) ?? []
        if questions.isEmpty {
            phase = .finished
        } else {
            beginQuestion()
        }
    }

    func restart() {
        started = false
        index = 0
        score = 0
        streak = 0
        bestStreak = 0
        correctCount = 0
        misses = []
        selectedIndex = nil
        phase = .answering
        startIfNeeded()
    }

    func select(_ optionIndex: Int) {
        guard phase == .answering, let question = current,
              question.options.indices.contains(optionIndex) else { return }
        tickTask?.cancel()
        selectedIndex = optionIndex
        lastCorrect = question.options[optionIndex].correct
        lastPoints = Scoring.points(correct: lastCorrect, timeRemainingFraction: remaining)
        score += lastPoints
        if lastCorrect {
            streak += 1
            bestStreak = max(bestStreak, streak)
            correctCount += 1
        } else {
            streak = 0
            misses.append(question)
        }
        phase = .revealed
    }

    func next() {
        guard phase == .revealed else { return }
        if isLastQuestion {
            phase = .finished
            Stats.record(category: category, score: score, answered: questions.count, correct: correctCount, streak: bestStreak)
        } else {
            index += 1
            beginQuestion()
        }
    }

    private func beginQuestion() {
        selectedIndex = nil
        remaining = 1
        phase = .answering
        deadline = Date().addingTimeInterval(Self.secondsPerQuestion)
        tickTask?.cancel()
        tickTask = Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(50))
                guard let self, self.phase == .answering else { return }
                self.tick()
            }
        }
    }

    private func tick() {
        remaining = max(0, deadline.timeIntervalSinceNow / Self.secondsPerQuestion)
        if remaining <= 0 {
            timeUp()
        }
    }

    private func timeUp() {
        guard phase == .answering, let question = current else { return }
        tickTask?.cancel()
        selectedIndex = nil
        lastCorrect = false
        lastPoints = 0
        streak = 0
        misses.append(question)
        phase = .revealed
    }
}
