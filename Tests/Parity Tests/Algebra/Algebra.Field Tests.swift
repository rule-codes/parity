#if Algebra
    import Algebra
    import Optic
    import Parity
    import Testing

    @Suite
    struct `Algebra.Field Tests` {
        @Test(arguments: Parity.allCases, Parity.allCases)
        func `the field of parities is the integers modulo two`(_ lhs: Parity, _ rhs: Parity) throws {
            let field = Algebra.Field<Parity>.z2
            #expect(field.adding(lhs, rhs) == lhs.adding(rhs))
            #expect(field.multiplying(lhs, rhs) == lhs.multiplying(rhs))
            #expect(field.negating(lhs) == lhs)
            #expect(try field.reciprocal(.odd) == .odd)
            #expect(throws: (any Swift::Error).self) { try field.reciprocal(.even) }
        }

        @Test(arguments: [false, true], [false, true])
        func `an isomorphism carries the field to another carrier`(_ lhs: Swift::Bool, _ rhs: Swift::Bool) throws {
            let bits = Optic<Swift::Bool, Swift::Bool, Parity, Parity>.Isomorphism(forward: { $0 ? .odd : .even }, backward: { $0 == .odd })
            let field = Algebra.Field<Swift::Bool>.z2(via: bits)
            #expect(field.zero == false)
            #expect(field.one == true)
            #expect(field.adding(lhs, rhs) == (lhs != rhs))
            #expect(field.multiplying(lhs, rhs) == (lhs && rhs))
            #expect(try field.reciprocal(true) == true)
            #expect(throws: (any Swift::Error).self) { try field.reciprocal(false) }
        }
    }
#endif
