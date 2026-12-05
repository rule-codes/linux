// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "linux",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [

        .library(name: "Linux Kernel File", targets: ["Linux Kernel File"]),
        .library(name: "Linux Kernel IO Uring", targets: ["Linux Kernel IO Uring"]),
        .library(name: "Linux Kernel Process", targets: ["Linux Kernel Process"]),
        .library(name: "Linux Kernel Thread", targets: ["Linux Kernel Thread"]),
        .library(name: "Linux Kernel Random", targets: ["Linux Kernel Random"]),

        .library(name: "Linux", targets: ["Linux"]),
    ],
    traits: [
        .trait(name: "Loader", description: "Dynamic library loader (dlopen/dlsym)")
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/linux-kernel",
            branch: "main",
            traits: [.trait(name: "Loader", condition: .when(traits: ["Loader"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/random",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/error",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/iso-9945", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/posix",
            branch: "main",
            traits: [.trait(name: "Loader", condition: .when(traits: ["Loader"]))]
        ),
    ],
    targets: [

        .target(
            name: "Linux Kernel File",
            dependencies: [
                .product(name: "Linux Kernel", package: "linux-kernel"),
                .product(name: "ISO 9945 Kernel File", package: "iso-9945"),
            ]
        ),
        .target(
            name: "Linux Kernel IO Uring",
            dependencies: [
                .product(name: "Linux Kernel", package: "linux-kernel"),
                .product(name: "ISO 9945 Kernel Environment", package: "iso-9945"),
                .product(name: "POSIX Kernel", package: "posix"),
            ]
        ),

        .target(
            name: "Linux Kernel Process",
            dependencies: [
                .product(name: "Linux Kernel", package: "linux-kernel"),
                .product(name: "ISO 9945", package: "iso-9945"),
                .product(name: "ISO 9945 Kernel File", package: "iso-9945"),
                .product(name: "Error", package: "error"),
            ]
        ),
        .target(
            name: "Linux Kernel Thread",
            dependencies: [
                .target(name: "Linux Kernel Process"),
                .product(name: "Linux Kernel", package: "linux-kernel"),
                .product(name: "ISO 9945 Kernel Thread", package: "iso-9945"),
                .product(name: "ISO 9945 Kernel System", package: "iso-9945"),
                .product(name: "Error", package: "error"),
            ]
        ),
        .target(
            name: "Linux Kernel Random",
            dependencies: [
                .product(name: "Linux Kernel", package: "linux-kernel"),
                .product(name: "Random", package: "random"),
                .product(name: "Cardinal", package: "cardinal"),
            ]
        ),

        .target(
            name: "Linux",
            dependencies: [
                .target(name: "Linux Kernel File"),
                .target(name: "Linux Kernel IO Uring"),
                .target(name: "Linux Kernel Process"),
                .target(name: "Linux Kernel Thread"),
                .target(name: "Linux Kernel Random"),

                .product(name: "Linux Kernel", package: "linux-kernel"),
                .product(name: "Linux Kernel Loader", package: "linux-kernel"),
                // Not "Linux Kernel Memory Standard": its tracker defines malloc and free, so a static link fails (linux-kernel#1).
                .product(name: "POSIX Kernel", package: "posix"),
                .product(name: "ISO 9945 Kernel", package: "iso-9945"),
                .product(name: "ISO 9945", package: "iso-9945"),
                .product(name: "ISO 9945 Kernel Thread", package: "iso-9945"),
            ]
        ),

        .executableTarget(
            name: "linux-thread-stack-fixture",
            dependencies: [
                .target(name: "Linux Kernel Thread")
            ],
            path: "Tests/Fixture"
        ),

        .testTarget(
            name: "Linux Kernel IO Uring Tests",
            dependencies: [
                .target(name: "Linux Kernel IO Uring")
            ]
        ),
        .testTarget(
            name: "Linux Kernel Process Tests",
            dependencies: [
                .target(name: "Linux Kernel Process"),
                .product(name: "ISO 9945 Kernel Process", package: "iso-9945"),
            ]
        ),
        .testTarget(
            name: "Linux Kernel Random Tests",
            dependencies: [
                .target(name: "Linux Kernel Random")
            ]
        ),
        .testTarget(
            name: "Linux Kernel Thread Tests",
            dependencies: [
                .target(name: "linux-thread-stack-fixture"),
                .target(name: "Linux Kernel Thread"),
                .product(name: "ISO 9945 Kernel Process", package: "iso-9945"),
            ]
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
