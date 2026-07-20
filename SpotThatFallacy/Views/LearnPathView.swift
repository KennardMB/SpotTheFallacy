import SwiftUI
import FallacyContent
import FallacyUI

private enum LearnDestination: Hashable {
    case foundation(id: String, title: String, body: String)
    case fallacy(Fallacy)
    case quiz(category: String)
}

/// LEARN tab root: the Duolingo-style skill path built from the existing quiz
/// categories, gated by LearnProgress.
struct LearnPathView: View {
    @State private var vm = LearnPathViewModel()
    @State private var path: [LearnDestination] = []

    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HStack(alignment: .firstTextBaseline) {
                        Text("Learn")
                            .font(Arcade.heading(.title))
                            .foregroundStyle(Arcade.ink)
                        Spacer()
                        Text("Streak \(vm.bestStreak)")
                            .font(.footnote.weight(.bold))
                            .foregroundStyle(Arcade.onAccent)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .arcadePill(Arcade.lime, filled: true)
                    }
                    .padding(.top, 12)

                    ForEach(vm.units) { unit in
                        unitSection(unit)
                    }
                }
                .padding(20)
            }
            .background(Arcade.bg.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: LearnDestination.self) { destination in
                switch destination {
                case .foundation(let id, let title, let body):
                    FoundationLessonView(title: title, body: body) {
                        vm.markFoundationComplete(id)
                    }
                case .fallacy(let fallacy):
                    FallacyDetailView(fallacy: fallacy)
                case .quiz(let category):
                    QuizView(category: category)
                }
            }
            .onAppear { vm.load() }
        }
    }

    private func unitSection(_ unit: LearnUnit) -> some View {
        let color = Arcade.accent(forIndex: unit.colorIndex)
        let locked = isUnitLocked(unit)
        return VStack(spacing: 4) {
            VStack(alignment: .leading, spacing: 2) {
                Text(unit.title.uppercased())
                    .font(.caption2.weight(.heavy))
                    .foregroundStyle(Arcade.onAccent.opacity(0.7))
                Text(unit.title)
                    .font(Arcade.heading(.headline))
                    .foregroundStyle(Arcade.onAccent)
                Text(unit.subtitle)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Arcade.onAccent.opacity(0.75))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(14)
            .arcadeTile(color)
            .opacity(locked ? 0.5 : 1)
            .padding(.vertical, 10)

            ForEach(Array(unit.nodes.enumerated()), id: \.element.id) { index, node in
                nodeRow(node, unit: unit, color: color, alignment: alignment(for: index))
                if index < unit.nodes.count - 1 {
                    PathConnector(from: offsetFraction(index), to: offsetFraction(index + 1))
                        .stroke(Arcade.dim.opacity(0.35), style: StrokeStyle(lineWidth: 3, lineCap: .round, dash: [6, 8]))
                        .frame(maxWidth: .infinity, minHeight: 36, maxHeight: 36)
                }
            }
        }
    }

    private func nodeRow(_ node: LearnNode, unit: LearnUnit, color: Color, alignment: Alignment) -> some View {
        let state = vm.state(for: node)
        return LearnNodeView(node: node, state: state, color: color)
            .frame(maxWidth: .infinity, alignment: alignment)
            .contentShape(Rectangle())
            .onTapGesture { navigate(to: node, state: state) }
            .disabled(state == .locked)
    }

    private func navigate(to node: LearnNode, state: LearnNodeState) {
        guard state != .locked else { return }
        switch node.kind {
        case .foundation(let title, let body):
            path.append(.foundation(id: node.id, title: title, body: body))
        case .fallacy(let fallacy):
            path.append(.fallacy(fallacy))
        case .mixedPractice(let category):
            path.append(.quiz(category: category))
        }
    }

    private func isUnitLocked(_ unit: LearnUnit) -> Bool {
        guard let first = unit.nodes.first else { return false }
        return vm.state(for: first) == .locked
    }

    private func offsetFraction(_ index: Int) -> CGFloat {
        [0.5, 0.75, 0.25][index % 3]
    }

    private func alignment(for index: Int) -> Alignment {
        switch offsetFraction(index) {
        case 0.25: .leading
        case 0.75: .trailing
        default: .center
        }
    }
}

private struct LearnNodeView: View {
    let node: LearnNode
    let state: LearnNodeState
    let color: Color

    private var circleSize: CGFloat { state == .current ? 64 : 56 }

    var body: some View {
        VStack(spacing: 6) {
            if state == .current {
                Text("START")
                    .font(.caption2.weight(.heavy))
                    .foregroundStyle(Arcade.onAccent)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .arcadePill(color, filled: true)
            }
            ZStack(alignment: .topTrailing) {
                Circle()
                    .fill(fill)
                    .frame(width: circleSize, height: circleSize)
                    .overlay(
                        Circle().strokeBorder(
                            border,
                            style: StrokeStyle(lineWidth: state == .current ? 3 : 2, dash: state == .locked || isAvailable ? [4, 5] : [])
                        )
                    )
                    .overlay(icon)
                    .shadow(color: state == .current ? color.opacity(0.45) : .clear, radius: 8)
                if state == .complete {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.callout)
                        .foregroundStyle(color)
                        .background(Circle().fill(Arcade.onAccent).padding(1))
                        .offset(x: 3, y: -3)
                }
            }
            Text(node.title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(state == .locked ? Arcade.dim : Arcade.ink)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .frame(width: 92)
        }
        .opacity(state == .locked ? 0.45 : 1)
        .padding(.vertical, 4)
    }

    private var isAvailable: Bool { state == .available }

    private var fill: Color {
        state == .complete ? color : Arcade.surface
    }

    private var border: Color {
        switch state {
        case .complete: Arcade.outline
        case .current, .available: color
        case .locked: Arcade.dim.opacity(0.4)
        }
    }

    private var icon: some View {
        Group {
            if isAvailable {
                Image(systemName: "star.fill")
                    .font(.system(size: circleSize * 0.34, weight: .bold))
                    .foregroundStyle(color)
            } else {
                Circle()
                    .fill(state == .complete ? Arcade.onAccent : color)
                    .frame(width: circleSize * 0.3, height: circleSize * 0.3)
            }
        }
    }
}

/// A dashed S-curve between two nodes at different horizontal fractions of the row's width.
private struct PathConnector: Shape {
    let from: CGFloat
    let to: CGFloat

    func path(in rect: CGRect) -> Path {
        let x0 = rect.width * from
        let x1 = rect.width * to
        var path = Path()
        path.move(to: CGPoint(x: x0, y: rect.minY))
        path.addCurve(
            to: CGPoint(x: x1, y: rect.maxY),
            control1: CGPoint(x: x0, y: rect.minY + rect.height * 0.4),
            control2: CGPoint(x: x1, y: rect.maxY - rect.height * 0.4)
        )
        return path
    }
}

#Preview {
    LearnPathView()
        .preferredColorScheme(.dark)
        .tint(Arcade.lime)
}
