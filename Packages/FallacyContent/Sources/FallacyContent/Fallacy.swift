import Foundation

/// One Fallacy-Dex entry (PRD §14's `fallacies` shape, extended for the learn tab).
public struct Fallacy: Codable, Identifiable, Hashable, Sendable {
    public let id: String
    public let name: String
    public let track: String
    /// One-liner: what it is.
    public let shortDefinition: String
    /// The tell — red-flag phrasing that marks the pattern.
    public let howToSpot: String
    /// Weakened-dose, tier-1-style cartoon example (inoculation model, PRD §5.1).
    public let example: String
    /// When the pattern is legitimate — the fallacy-fallacy safeguard (PRD §5.2).
    public let notAFallacyWhen: String
    /// Link to the broader concept family.
    public let theoryBlurb: String
}
