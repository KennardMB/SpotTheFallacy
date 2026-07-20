import Foundation
import FallacyContent

/// Where tapping a Learn node should navigate.
enum LearnNodeKind {
    case foundation(title: String, body: String)
    case fallacy(Fallacy)
    case mixedPractice(category: String)
}

/// One node on the Learn path — a lesson, a fallacy to drill, or a unit's practice shortcut.
struct LearnNode: Identifiable {
    let id: String
    let title: String
    let kind: LearnNodeKind

    /// The key this node's completion is tracked under in `LearnProgress`. Mixed-practice
    /// nodes aren't individually tracked — they're a shortcut, not a lesson.
    var progressKey: String? {
        switch kind {
        case .foundation: id
        case .fallacy(let fallacy): fallacy.id
        case .mixedPractice: nil
        }
    }
}

/// One themed group of nodes on the Learn path (PRD's "unit").
struct LearnUnit: Identifiable {
    let id: String
    let title: String
    let subtitle: String
    let colorIndex: Int
    let nodes: [LearnNode]
}

/// Builds the Learn path from the existing quiz content: a static Foundations
/// unit, then one unit per quiz category holding the distinct fallacies drilled
/// there plus a "Mixed Practice" shortcut into that category's timed round.
enum LearnPath {
    static let foundationsUnitID = "foundations"

    static func buildUnits() -> [LearnUnit] {
        var units: [LearnUnit] = [foundationsUnit()]

        let categories = (try? QuestionBank.categories()) ?? []
        let allFallacies = (try? FallacyBank.all()) ?? []
        let allQuestions = (try? QuestionBank.all()) ?? []

        for (index, category) in categories.enumerated() {
            var seenFallacyIDs = Set<String>()
            let fallacyNodes = allQuestions
                .filter { $0.category == category }
                .compactMap { question -> Fallacy? in
                    guard seenFallacyIDs.insert(question.fallacyId).inserted else { return nil }
                    return allFallacies.first { $0.id == question.fallacyId }
                }
                .map { fallacy in
                    LearnNode(id: "\(category)-\(fallacy.id)", title: fallacy.name, kind: .fallacy(fallacy))
                }

            var nodes = fallacyNodes
            nodes.append(LearnNode(id: "mixed-\(category)", title: "Mixed Practice", kind: .mixedPractice(category: category)))
            units.append(LearnUnit(id: category, title: category, subtitle: "Spot the patterns", colorIndex: index + 1, nodes: nodes))
        }

        return units
    }

    private static func foundationsUnit() -> LearnUnit {
        let nodes = [
            LearnNode(
                id: "what-is-a-fallacy",
                title: "What Is a Fallacy?",
                kind: .foundation(
                    title: "What Is a Fallacy?",
                    body: "A fallacy is a flaw in reasoning — an argument that looks persuasive but doesn't actually support its conclusion. Fallacies show up everywhere: conversations, ads, debates, the news. Learning to name them is the first step to spotting them."
                )
            ),
            LearnNode(
                id: "why-it-matters",
                title: "Why It Matters",
                kind: .foundation(
                    title: "Why It Matters",
                    body: "Bad arguments win when nobody notices the trick. Spotting a fallacy doesn't mean the other person is wrong — but it does mean their reasoning isn't the reason to agree. Naming the pattern keeps you thinking instead of just reacting."
                )
            ),
        ]
        return LearnUnit(id: foundationsUnitID, title: "Foundations", subtitle: "What fallacies are — and why they matter", colorIndex: 0, nodes: nodes)
    }
}
