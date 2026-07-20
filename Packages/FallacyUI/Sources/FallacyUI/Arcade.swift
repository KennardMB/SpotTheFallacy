import SwiftUI

/// Design 2a tokens shared by every screen: near-black ground, bold black
/// outlines, a four-color accent rotation (lime/purple/orange/pink), rounded
/// system fonts standing in for Poppins (heading) and Inter (body).
public enum Arcade {
    public enum Radius {
        public static let pill: CGFloat = 999
        public static let card: CGFloat = 20
        public static let answer: CGFloat = 16
        public static let sheet: CGFloat = 28
    }

    public static let bg = Color(red: 0.07, green: 0.07, blue: 0.07)
    public static let surface = Color(red: 0.11, green: 0.11, blue: 0.11)
    public static let outline = Color.black
    public static let ink = Color(white: 0.96)
    public static let dim = Color(white: 0.96).opacity(0.55)
    /// Text color used on filled accent surfaces (tiles, primary buttons).
    public static let onAccent = Color(red: 0.08, green: 0.08, blue: 0.08)

    public static let lime = Color(red: 0.706, green: 0.914, blue: 0.247)
    public static let purple = Color(red: 0.549, green: 0.478, blue: 0.902)
    public static let orange = Color(red: 0.945, green: 0.353, blue: 0.169)
    public static let pink = Color(red: 0.949, green: 0.631, blue: 0.612)
    /// Wrong-answer feedback only — not part of the category rotation.
    public static let danger = Color(red: 1.00, green: 0.30, blue: 0.35)

    /// The four accent colors, in rotation order (category tiles, unit cards, option borders).
    public static let accents = [lime, purple, orange, pink]

    public static func accent(forIndex index: Int) -> Color {
        accents[((index % accents.count) + accents.count) % accents.count]
    }

    /// Poppins stand-in: rounded system font.
    public static func heading(_ style: Font.TextStyle = .headline, weight: Font.Weight = .heavy) -> Font {
        .system(style, design: .rounded).weight(weight)
    }
}

public extension View {
    /// Dark surface card or row with a bold 2px border — quiz options, list rows, panels.
    func arcadePanel(_ border: Color = Arcade.outline, fill: Color = Arcade.surface, radius: CGFloat = Arcade.Radius.card) -> some View {
        self
            .background(fill)
            .clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: radius, style: .continuous).strokeBorder(border, lineWidth: 2))
    }

    /// Solid accent-filled tile with a black border and dark ink — category tiles, unit headers.
    func arcadeTile(_ color: Color, radius: CGFloat = Arcade.Radius.card) -> some View {
        self
            .background(color)
            .clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: radius, style: .continuous).strokeBorder(Arcade.outline, lineWidth: 2))
    }

    /// Small pill badge — filled (streak counter) or outlined (timer).
    func arcadePill(_ color: Color, filled: Bool) -> some View {
        Group {
            if filled {
                self.background(Capsule().fill(color)).overlay(Capsule().strokeBorder(Arcade.outline, lineWidth: 2))
            } else {
                self.overlay(Capsule().strokeBorder(color, lineWidth: 2))
            }
        }
    }
}

/// Full-width arcade CTA button: solid accent pill (primary) or outlined pill (secondary).
public struct ArcadeButtonStyle: ButtonStyle {
    public enum Kind {
        case filled
        case outlined
    }

    private let color: Color
    private let kind: Kind

    public init(_ color: Color, kind: Kind = .filled) {
        self.color = color
        self.kind = kind
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(Arcade.heading(.headline))
            .foregroundStyle(kind == .filled ? Arcade.onAccent : color)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .background(kind == .filled ? color : Arcade.surface)
            .clipShape(Capsule())
            .overlay(Capsule().strokeBorder(kind == .filled ? Arcade.outline : color, lineWidth: 2))
            .opacity(configuration.isPressed ? 0.7 : 1)
    }
}

public extension ButtonStyle where Self == ArcadeButtonStyle {
    static func arcade(_ color: Color, kind: ArcadeButtonStyle.Kind = .filled) -> ArcadeButtonStyle { .init(color, kind: kind) }
}
