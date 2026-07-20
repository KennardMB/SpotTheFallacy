import SwiftUI

/// Kahoot-style answer button in bold-sticker dress: fixed color/shape pairing
/// per grid slot (PRD §9), with a bounce on the correct answer and a shake on
/// a wrong pick.
public struct OptionButton: View {
    public enum Phase {
        /// Answering — tappable.
        case idle
        /// Reveal — the correct answer.
        case correct
        /// Reveal — the player's wrong pick.
        case wrongPick
        /// Reveal — unselected wrong options, dimmed.
        case dimmed
    }

    private static let slotColors = Arcade.accents
    private static let slotSymbols = ["circle.fill", "square.fill", "diamond.fill", "triangle.fill"]

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let label: String
    private let slot: Int
    private let phase: Phase
    private let action: () -> Void

    public init(label: String, slot: Int, phase: Phase, action: @escaping () -> Void) {
        self.label = label
        self.slot = min(max(slot, 0), 3)
        self.phase = phase
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    Image(systemName: Self.slotSymbols[slot])
                        .font(.callout)
                        .foregroundStyle(symbolColor)
                    Spacer()
                    if let badge {
                        Image(systemName: badge)
                            .font(.subheadline.weight(.bold))
                    }
                }
                Spacer(minLength: 14)
                Text(label)
                    .font(.footnote.weight(.semibold))
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .foregroundStyle(foreground)
            .padding(12)
            .frame(maxWidth: .infinity, minHeight: 130, alignment: .topLeading)
            .arcadePanel(border, fill: fill, radius: Arcade.Radius.answer)
            .opacity(phase == .dimmed ? 0.5 : 1)
            .scaleEffect(phase == .correct && !reduceMotion ? 1.05 : 1)
            .animation(.spring(response: 0.3, dampingFraction: 0.35), value: phase)
            .keyframeAnimator(initialValue: 0.0, trigger: phase == .wrongPick) { view, shakeX in
                view.offset(x: phase == .wrongPick && !reduceMotion ? shakeX : 0)
            } keyframes: { _ in
                KeyframeTrack(\.self) {
                    LinearKeyframe(-9.0, duration: 0.06)
                    LinearKeyframe(9.0, duration: 0.06)
                    LinearKeyframe(-6.0, duration: 0.06)
                    LinearKeyframe(6.0, duration: 0.06)
                    LinearKeyframe(0.0, duration: 0.06)
                }
            }
        }
        .buttonStyle(.plain)
        .disabled(phase != .idle)
    }

    private var fill: Color {
        switch phase {
        case .correct: Arcade.lime
        case .wrongPick: Arcade.danger
        case .idle, .dimmed: Arcade.surface
        }
    }

    private var border: Color {
        switch phase {
        case .correct: Arcade.lime
        case .wrongPick: Arcade.danger
        case .idle, .dimmed: Self.slotColors[slot]
        }
    }

    private var foreground: Color {
        switch phase {
        case .correct: Arcade.onAccent
        case .wrongPick: .white
        case .idle, .dimmed: Arcade.ink
        }
    }

    private var symbolColor: Color {
        switch phase {
        case .correct: Arcade.onAccent
        case .wrongPick: .white
        case .idle, .dimmed: Self.slotColors[slot]
        }
    }

    private var badge: String? {
        switch phase {
        case .correct: "checkmark.circle.fill"
        case .wrongPick: "xmark.circle.fill"
        case .idle, .dimmed: nil
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        OptionButton(label: "Appeal to authority", slot: 0, phase: .idle) {}
        OptionButton(label: "Straw man", slot: 1, phase: .correct) {}
        OptionButton(label: "Ad hominem", slot: 2, phase: .wrongPick) {}
        OptionButton(label: "Not a fallacy — valid argument", slot: 3, phase: .dimmed) {}
    }
    .padding()
    .background(Arcade.bg)
}
