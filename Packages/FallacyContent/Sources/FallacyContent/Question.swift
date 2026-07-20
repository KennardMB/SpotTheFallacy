import Foundation

/// One quiz question, decoded 1:1 from the authored JSON schema (PRD §10).
public struct Question: Codable, Identifiable, Hashable, Sendable {
    public struct Option: Codable, Hashable, Sendable {
        public let label: String
        public let correct: Bool
    }

    /// Symbolic imagery only — never real people (PRD §12).
    /// `type` is "icon" (an SF Symbol name) or "chart" (Track F, post-MVP).
    public struct QuestionImage: Codable, Hashable, Sendable {
        public let type: String
        public let value: String
    }

    public let id: String
    public let fallacyId: String
    public let track: String
    public let category: String
    public let tier: Int
    public let prompt: String
    public let image: QuestionImage?
    public let options: [Option]
    public let why: String
    public let theory: String
    public let sourceUrl: String?

    /// The same question with answer positions randomized for presentation.
    public func shufflingOptions() -> Question {
        Question(
            id: id, fallacyId: fallacyId, track: track, category: category,
            tier: tier, prompt: prompt, image: image,
            options: options.shuffled(), why: why, theory: theory, sourceUrl: sourceUrl
        )
    }
}
