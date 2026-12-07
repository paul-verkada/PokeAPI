import XCTest
@testable import PokeAPI

final class PokeAPITests: XCTestCase {
    func testExample() async throws {
      let pokemons = try await PokeAPI.listPokemon()
      XCTAssertEqual(pokemons.map(\.id), Array(1...20))
    }
}
