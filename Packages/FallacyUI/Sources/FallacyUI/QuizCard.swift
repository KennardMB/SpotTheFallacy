import SwiftUI
import FallacyContent

/// Prompt card. The image frame only exists when the question has an image —
/// no empty placeholder box otherwise (PRD §9).
public struct QuizCard: View {
    private let question: Question

    public init(question: Question) {
        self.question = question
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            if let image = question.image, image.type == "icon" {
                Image(systemName: image.value)
                    .font(.system(size: 36, weight: .bold))
                    .foregroundStyle(Arcade.lime)
                    .frame(maxWidth: .infinity, minHeight: 96)
                    .arcadePanel(Arcade.outline, fill: Arcade.surface)
                    .accessibilityHidden(true)
            }
            Text(question.prompt)
                .font(Arcade.heading(.title3, weight: .bold))
                .foregroundStyle(Arcade.ink)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
