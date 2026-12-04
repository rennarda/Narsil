import Foundation

/// A system uses one style for all planets, in order away from its star.
public enum SystemNameStyle: Int, CaseIterable {
    case arabic, roman, letters, greek
}

public enum SystemNameGenerator {
    /// A catalogue identifier without an orbital or main-world suffix.
    public static func catalogBaseName() -> String {
        var generator = Generator(pattern: "sectorname")
        generator.patterns = ["[sectorname]", "[Alpha][Alpha]-[100-999]", "[Alpha|Beta|Gamma|Delta|Epsilon|Tau|Omega] [100-999]", "[Alpha|Beta|Gamma|Delta|Epsilon|Zeta|Eta|Theta|Iota|Kappa|Lambda|Mu|Nu|Xi|Omicron|Pi|Rho|Sigma|Tau|Upsilon|Phi|Chi|Psi|Omega] [planetinitial][planetvowel][planetmedial][planetvowel][planetend][is|ae|i]"]
        return generator.generate()
    }

    public static func planetName(system: String, position: Int, style: SystemNameStyle) -> String {
        precondition(position > 0, "Planet positions are one-based")
        return "\(system) \(designation(position, style: style))"
    }

    /// Moons are numbered independently from their planet, in an alternate style.
    public static func moonName(system: String, planetPosition: Int, moonPosition: Int, style: SystemNameStyle) -> String {
        precondition(moonPosition > 0, "Moon positions are one-based")
        let moonStyle: SystemNameStyle = style == .letters ? .arabic : .letters
        return "\(planetName(system: system, position: planetPosition, style: style))-\(designation(moonPosition, style: moonStyle))"
    }

    private static func designation(_ value: Int, style: SystemNameStyle) -> String {
        switch style {
        case .arabic: return String(value)
        case .letters:
            var number = value
            var result = ""
            while number > 0 {
                number -= 1
                result = String(UnicodeScalar(97 + number % 26)!) + result
                number /= 26
            }
            return result
        case .greek:
            let names = ["Alpha", "Beta", "Gamma", "Delta", "Epsilon", "Zeta", "Eta", "Theta", "Iota", "Kappa", "Lambda", "Mu", "Nu", "Xi", "Omicron", "Pi", "Rho", "Sigma", "Tau", "Upsilon", "Phi", "Chi", "Psi", "Omega"]
            let index = (value - 1) % names.count
            let cycle = (value - 1) / names.count
            return names[index] + (cycle == 0 ? "" : "-\(cycle + 1)")
        case .roman:
            let symbols = [(1000, "M"), (900, "CM"), (500, "D"), (400, "CD"), (100, "C"), (90, "XC"), (50, "L"), (40, "XL"), (10, "X"), (9, "IX"), (5, "V"), (4, "IV"), (1, "I")]
            var remainder = value
            var result = ""
            for (amount, symbol) in symbols {
                while remainder >= amount { result += symbol; remainder -= amount }
            }
            return result
        }
    }
}
