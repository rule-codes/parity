#if (os(macOS) || os(Linux)) && !DEBUG
    import Algebra
    import Benchmark
    import Optic
    import Parity
    import Testing

    extension Allocations {
        static var identity: Optic<Parity, Parity, Parity, Parity>.Isomorphism {
            .init(forward: { $0 }, backward: { $0 })
        }

        // CEILING: The combining closure keeps the isomorphism in one closure context.
        @Test
        func `Algebra.Group.z2(via:)`() {
            let identity = Self.identity
            Self.record("Algebra.Group.z2(via:)", expected: 1) { Benchmark.consume(Algebra.Group<Parity>.z2(via: identity)) }
        }

        // CEILING: The group's combining closure keeps the isomorphism in one closure context.
        @Test
        func `Algebra.Group.Abelian.z2(via:)`() {
            let identity = Self.identity
            Self.record("Algebra.Group.Abelian.z2(via:)", expected: 1) {
                Benchmark.consume(Algebra.Group<Parity>.Abelian.z2(via: identity))
            }
        }

        // CEILING: Addition, multiplication and the reciprocal are three closures, and each
        //   keeps the isomorphism in its own closure context.
        @Test
        func `Algebra.Field.z2(via:)`() {
            let identity = Self.identity
            Self.record("Algebra.Field.z2(via:)", expected: 3) { Benchmark.consume(Algebra.Field<Parity>.z2(via: identity)) }
        }
    }
#endif
