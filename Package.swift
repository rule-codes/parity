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
        .library(name: "Parity", targets: ["Parity"])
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
        .target(
            name: "Parity",
            dependencies: [
                .product(name: "Algebra", package: "algebra"),
                .product(name: "Optic", package: "optic"),
                .product(name: "Pair", package: "pair"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Index", package: "index"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Sources/Parity"
        ),

        .testTarget(
            name: "Parity Tests",
            dependencies: [
                .target(name: "Parity"),
                .product(name: "Pair", package: "pair"),
                .product(name: "Algebra", package: "algebra"),
                .product(name: "Optic", package: "optic"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Ordinal", package: "ordinal"),
            ],
            path: "Tests/Parity Tests"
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
