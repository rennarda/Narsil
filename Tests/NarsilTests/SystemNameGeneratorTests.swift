import XCTest
@testable import Narsil

final class SystemNameGeneratorTests: XCTestCase {
    func testPlanetPositions() {
        XCTAssertEqual(SystemNameGenerator.planetName(system: "Vega", position: 1, style: .arabic), "Vega 1")
        XCTAssertEqual(SystemNameGenerator.planetName(system: "Vega", position: 4, style: .roman), "Vega IV")
        XCTAssertEqual(SystemNameGenerator.planetName(system: "Vega", position: 3, style: .letters), "Vega c")
        XCTAssertEqual(SystemNameGenerator.planetName(system: "Vega", position: 2, style: .greek), "Vega Beta")
        XCTAssertEqual(SystemNameGenerator.planetName(system: "Vega", position: 27, style: .letters), "Vega aa")
        XCTAssertEqual(SystemNameGenerator.planetName(system: "Vega", position: 25, style: .greek), "Vega Alpha-2")
    }

    func testMoonsUseSeparateOrderedScheme() {
        XCTAssertEqual(SystemNameGenerator.moonName(system: "Vega", planetPosition: 2, moonPosition: 1, style: .roman), "Vega II-a")
        XCTAssertEqual(SystemNameGenerator.moonName(system: "Vega", planetPosition: 2, moonPosition: 2, style: .letters), "Vega b-2")
    }

    func testCatalogBaseNameIsNotEmpty() {
        for _ in 0..<20 { XCTAssertFalse(SystemNameGenerator.catalogBaseName().isEmpty) }
    }
}
