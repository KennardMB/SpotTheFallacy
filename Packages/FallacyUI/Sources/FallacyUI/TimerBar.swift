import SwiftUI

/// Countdown pill (PRD §9): outlined mm:ss badge that recolors
/// lime → orange → danger as time drains.
public struct TimerBar: View {
    private let fraction: Double
    private let seconds: Int

    public init(fraction: Double, seconds: Int) {
        self.fraction = min(max(fraction, 0), 1)
        self.seconds = max(seconds, 0)
    }

    public var body: some View {
        Text(String(format: "00:%02d", seconds))
            .font(.footnote.weight(.bold).monospacedDigit())
            .foregroundStyle(color)
            .padding(.horizontal, 10)
            .padding(.vertical, 3)
            .arcadePill(color, filled: false)
            .accessibilityElement()
            .accessibilityLabel("Time remaining")
            .accessibilityValue("\(Int(fraction * 100)) percent")
    }

    private var color: Color {
        if fraction > 0.5 { Arcade.lime } else if fraction > 0.25 { Arcade.orange } else { Arcade.danger }
    }
}
