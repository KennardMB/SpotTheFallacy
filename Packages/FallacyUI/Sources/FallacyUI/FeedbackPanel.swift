import SwiftUI
import FallacyContent

/// Answer-reveal bottom sheet (PRD §9): result headline, "Why", "The theory",
/// a source link for real-world examples (PRD §12), and the next CTA.
public struct FeedbackPanel: View {
    public enum Result {
        /// `points` is nil in untimed practice — headline drops the score.
        case correct(points: Int?)
        case wrong
        case timedOut
    }

    private let question: Question
    private let result: Result
    private let isLastQuestion: Bool
    private let onNext: () -> Void

    public init(question: Question, result: Result, isLastQuestion: Bool, onNext: @escaping () -> Void) {
        self.question = question
        self.result = result
        self.isLastQuestion = isLastQuestion
        self.onNext = onNext
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            headline
                .font(Arcade.heading(.title3))
            section("Why", text: question.why)
            section("The theory", text: question.theory)
            if let url = question.sourceUrl.flatMap(URL.init) {
                Link(destination: url) {
                    Label("View source", systemImage: "arrow.up.right.square")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Arcade.lime)
                        .underline()
                }
            }
            Button(action: onNext) {
                Text(isLastQuestion ? "See results" : "Continue")
            }
            .buttonStyle(.arcade(Arcade.lime))
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Arcade.surface)
        .clipShape(UnevenRoundedRectangle(topLeadingRadius: Arcade.Radius.sheet, topTrailingRadius: Arcade.Radius.sheet))
        .overlay(
            UnevenRoundedRectangle(topLeadingRadius: Arcade.Radius.sheet, topTrailingRadius: Arcade.Radius.sheet)
                .strokeBorder(accentColor, lineWidth: 2)
        )
    }

    private func section(_ title: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption2.weight(.heavy))
                .textCase(.uppercase)
                .foregroundStyle(Arcade.dim)
            Text(text)
                .font(.subheadline)
                .foregroundStyle(Arcade.ink)
        }
    }

    private var headline: Text {
        let lead: String
        switch result {
        case .correct: lead = "Correct — "
        case .wrong: lead = "Not quite — "
        case .timedOut: lead = "Time's up — "
        }
        var text = Text(lead).foregroundStyle(Arcade.ink) + Text(correctLabel).foregroundStyle(accentColor)
        if case .correct(let points?) = result {
            text = text + Text(" +\(points)").foregroundStyle(Arcade.dim)
        }
        return text
    }

    private var correctLabel: String {
        question.options.first(where: \.correct)?.label ?? ""
    }

    private var accentColor: Color {
        switch result {
        case .correct: Arcade.lime
        case .wrong, .timedOut: Arcade.danger
        }
    }
}
