/// PRD §9 scoring formula:
/// points = correct ? (100 + round(100 * time_remaining_fraction)) : 0
public enum Scoring {
    public static func points(correct: Bool, timeRemainingFraction: Double) -> Int {
        guard correct else { return 0 }
        let fraction = min(max(timeRemainingFraction, 0), 1)
        return 100 + Int((100 * fraction).rounded())
    }
}
