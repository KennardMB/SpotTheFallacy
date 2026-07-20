import Foundation
import Observation
import FallacyContent

enum LearnNodeState {
    case locked
    case current
    case complete
    /// Mixed-practice: open once its unit's fallacy nodes are all complete, else locked. Never "complete".
    case available
}

/// Drives the Learn skill path: builds the units/nodes from the existing quiz
/// content and derives each node's lock/current/complete state from LearnProgress.
@MainActor @Observable
final class LearnPathViewModel {
    private(set) var units: [LearnUnit] = []
    private var completedFallacies: Set<String> = []
    private var completedFoundations: Set<String> = []

    var bestStreak: Int {
        Stats.all().values.map(\.bestStreak).max() ?? 0
    }

    /// Re-reads persisted progress and rebuilds state. Call on every appearance —
    /// progress changes happen in other screens pushed on top of this one.
    func load() {
        completedFallacies = LearnProgress.completedFallacyIDs()
        completedFoundations = LearnProgress.completedFoundationIDs()
        units = LearnPath.buildUnits()
    }

    func state(for node: LearnNode) -> LearnNodeState {
        if case .mixedPractice = node.kind {
            return mixedPracticeAvailable(for: node) ? .available : .locked
        }
        let linearNodes = units.flatMap { unit in unit.nodes.filter(isLinear) }
        guard let position = linearNodes.firstIndex(where: { $0.id == node.id }) else { return .locked }
        guard let firstIncomplete = linearNodes.firstIndex(where: { !isComplete($0) }) else { return .complete }
        if position < firstIncomplete { return .complete }
        if position == firstIncomplete { return .current }
        return .locked
    }

    func markFoundationComplete(_ id: String) {
        LearnProgress.markFoundationComplete(id)
        completedFoundations.insert(id)
    }

    private func isLinear(_ node: LearnNode) -> Bool {
        if case .mixedPractice = node.kind { return false }
        return true
    }

    private func isComplete(_ node: LearnNode) -> Bool {
        switch node.kind {
        case .foundation: completedFoundations.contains(node.id)
        case .fallacy(let fallacy): completedFallacies.contains(fallacy.id)
        case .mixedPractice: false
        }
    }

    private func mixedPracticeAvailable(for node: LearnNode) -> Bool {
        guard let unit = units.first(where: { $0.nodes.contains { $0.id == node.id } }) else { return false }
        let fallacyNodes = unit.nodes.filter { if case .fallacy = $0.kind { true } else { false } }
        return !fallacyNodes.isEmpty && fallacyNodes.allSatisfy(isComplete)
    }
}
