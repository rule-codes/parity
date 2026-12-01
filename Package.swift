// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "parity",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Parity", targets: ["Parity"]),

        .library(name: "Parity Foundation Integration", targets: ["Parity Foundation Integration"]),
        .library(name: "Parity Test Support", targets: ["Parity Test Support"]),
    ],
    traits: [
        .trait(name: "Finite", description: "Finite integration"),
        .trait(name: "Algebra", description: "Parity Algebra integration"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/optic", branch: "main"),
        .package(url: "https://github.com/rule-codes/algebra", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/pair",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/finite",
            branch: "main",
            traits: [
                .trait(name: "Algebra", condition: .when(traits: ["Finite"])),
                .trait(name: "Tagged", condition: .when(traits: ["Finite"])),
            ]
        ),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/index", branch: "main"),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
    ],
    targets: [
        .testTarget(
            name: "Parity Algebra Integration Tests",
            dependencies: [
                .target(name: "Parity"),
                .target(name: "Parity Test Support"),
                .product(name: "Algebra", package: "algebra", condition: .when(traits: ["Algebra"])),
                .product(name: "Optic", package: "optic", condition: .when(traits: ["Algebra"])),
            ],
            path: "Tests/Parity Algebra Integration Tests"
        ),
        .target(
            name: "Parity",
            dependencies: [
                .product(name: "Algebra", package: "algebra", condition: .when(traits: ["Algebra"])),
                .product(name: "Optic", package: "optic", condition: .when(traits: ["Algebra"])),
                .product(name: "Pair", package: "pair"),
                .product(name: "Finite", package: "finite", condition: .when(traits: ["Finite"])),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Finite"])),
                .product(name: "Ordinal", package: "ordinal", condition: .when(traits: ["Finite"])),
                .product(name: "Index", package: "index", condition: .when(traits: ["Finite"])),
                .product(name: "Tagged", package: "tagged", condition: .when(traits: ["Finite"])),
            ],
            path: "Sources/Parity"
        ),

        .target(
            name: "Parity Foundation Integration",
            dependencies: [
                .target(name: "Parity")
            ],
            path: "Sources/Parity Foundation Integration"
        ),
        .target(
            name: "Parity Test Support",
            dependencies: [
                .target(name: "Parity")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Parity Tests",
            dependencies: [
                .target(name: "Parity"),
                .target(name: "Parity Test Support"),
            ],
            path: "Tests/Parity Tests"
        ),
        .testTarget(
            name: "Parity Finite Algebra Migration Tests",
            dependencies: [
                .target(name: "Parity"),
                .product(name: "Finite", package: "finite", condition: .when(traits: ["Finite"])),
                .product(name: "Algebra", package: "algebra", condition: .when(traits: ["Finite"])),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Finite"])),
                .product(name: "Ordinal", package: "ordinal", condition: .when(traits: ["Finite"])),
            ],
            path: "Tests/Parity Finite Algebra Migration Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
