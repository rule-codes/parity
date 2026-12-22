#if Algebra
    import Algebra
    import Optic
    import Parity
    import Testing

    @Suite
    struct `Algebra.Group Tests` {
        @Test(arguments: Parity.allCases, Parity.allCases)
        func `the additive group adds parities`(_ lhs: Parity, _ rhs: Parity) {
            let group = Algebra.Group<Parity>.additive
            #expect(group.identity == .even)
            #expect(group(lhs, rhs) == lhs.adding(rhs))
            #expect(group(lhs, group.inverting(lhs)) == group.identity)
        }

        @Test(arguments: [false, true], [false, true])
        func `an isomorphism carries the group to another carrier`(_ lhs: Swift::Bool, _ rhs: Swift::Bool) {
            let bits = Optic<Swift::Bool, Swift::Bool, Parity, Parity>.Isomorphism(forward: { $0 ? .odd : .even }, backward: { $0 == .odd })
            let group = Algebra.Group<Swift::Bool>.z2(via: bits)
            let abelian = Algebra.Group<Swift::Bool>.Abelian.z2(via: bits)
            #expect(group.identity == false)
            #expect(group(lhs, rhs) == (lhs != rhs))
            #expect(group.inverting(lhs) == lhs)
            #expect(abelian.identity == group.identity)
            #expect(abelian(lhs, rhs) == group(lhs, rhs))
        }
    }
#endif
