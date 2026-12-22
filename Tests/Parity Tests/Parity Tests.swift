import Pair
import Parity
import Testing

enum `Parity Tests` {}

extension `Parity Tests` {
    @Suite
    struct `Parity values resolve through pairs` {
    }
}

extension `Parity Tests`.`Parity values resolve through pairs` {
    @Suite struct `Parity values resolve through pairs in their public representations` {}

    @Suite struct `No additional parity edge cases are defined` {}

    @Suite struct `No additional parity integration cases are defined` {}
}

extension `Parity Tests`.`Parity values resolve through pairs`.`Parity values resolve through pairs in their public representations` {

    @Test
    func `Parity Value typealias resolves through Pair`() {
        let value: Parity.Value<Int> = Pair(.even, 4)
        #expect(value.first == .even)
        #expect(value.second == 4)
    }

    @Test(arguments: -3...4, -3...4)
    func `parity of a sum and a product follows the integers`(_ lhs: Int, _ rhs: Int) {
        #expect(Parity(lhs).adding(Parity(rhs)) == Parity(lhs + rhs))
        #expect(Parity(lhs).multiplying(Parity(rhs)) == Parity(lhs * rhs))
    }

    @Test(arguments: -3...4)
    func `the opposite is the parity of the next integer`(_ value: Int) {
        #expect(Parity(value).opposite == Parity(value + 1))
        #expect(!Parity(value) == Parity(value - 1))
    }
}
