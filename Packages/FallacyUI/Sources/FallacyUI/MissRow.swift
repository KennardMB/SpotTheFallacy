import SwiftUI
import FallacyContent

/// One missed question in a recap list: prompt, the right answer, and why.
public struct MissRow: View {
    private let question: Question

    public init(question: Question) {
        self.question = question
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(question.prompt)
                .font(.footnote.weight(.semibold))
                .foregroundStyle(Arcade.ink)
            Text("✓ \(correctLabel)")
                .font(.caption.weight(.heavy))
                .foregroundStyle(Arcade.lime)
            Text(question.why)
                .font(.caption)
                .foregroundStyle(Arcade.dim)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .arcadePanel(Arcade.outline, fill: Arcade.surface)
    }

    private var correctLabel: String {
        question.options.first(where: \.correct)?.label ?? ""
    }
}
