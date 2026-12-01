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
        .library(name: "Linux Kernel Pipe", targets: ["Linux Kernel Pipe"]),
        .library(name: "Linux Kernel Socket", targets: ["Linux Kernel Socket"]),
        .library(name: "Linux Kernel Memory", targets: ["Linux Kernel Memory"]),
        .library(name: "Linux Kernel Descriptor", targets: ["Linux Kernel Descriptor"]),
        .library(name: "Linux Kernel Futex", targets: ["Linux Kernel Futex"]),
        .library(name: "Linux Kernel System", targets: ["Linux Kernel System"]),
        .library(name: "Linux Kernel Event", targets: ["Linux Kernel Event"]),
        .library(name: "Linux Kernel IO", targets: ["Linux Kernel IO"]),
        .library(name: "Linux Kernel IO Uring", targets: ["Linux Kernel IO Uring"]),
        .library(name: "Linux Kernel Process", targets: ["Linux Kernel Process"]),
        .library(name: "Linux Kernel Thread", targets: ["Linux Kernel Thread"]),
        .library(name: "Linux Kernel Random", targets: ["Linux Kernel Random"]),

        .library(name: "Linux Kernel", targets: ["Linux Kernel"]),

        .library(name: "Linux Loader", targets: ["Linux Loader"]),
        .library(name: "Linux Memory", targets: ["Linux Memory"]),
        .library(name: "Linux System", targets: ["Linux System"]),
        .library(name: "Linux Test Support", targets: ["Linux Test Support"]),
    ],
    traits: [
        .trait(name: "Loader", description: "Dynamic library loader (dlopen/dlsym)")
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/linux-standard",
            branch: "main",
            traits: [.trait(name: "Loader", condition: .when(traits: ["Loader"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/random",
            branch: "main"
        ),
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
                .product(name: "Linux Kernel File Standard", package: "linux-standard"),
                .product(name: "ISO 9945 Kernel File", package: "iso-9945"),
            ]
        ),
        .target(
            name: "Linux Kernel Pipe",
            dependencies: [
                .product(name: "Linux Kernel Pipe Standard", package: "linux-standard")
            ]
        ),
        .target(
            name: "Linux Kernel Socket",
            dependencies: [
                .product(name: "Linux Kernel Socket Standard", package: "linux-standard")
            ]
        ),
        .target(
            name: "Linux Kernel Memory",
            dependencies: [
                .product(name: "Linux Kernel Memory Standard", package: "linux-standard")
            ]
        ),
        .target(
            name: "Linux Kernel Descriptor",
            dependencies: [
                .product(name: "Linux Kernel Descriptor Standard", package: "linux-standard")
            ]
        ),
        .target(
            name: "Linux Kernel Futex",
            dependencies: [
                .product(name: "Linux Kernel Futex Standard", package: "linux-standard")
            ]
        ),
        .target(
            name: "Linux Kernel System",
            dependencies: [
                .product(name: "Linux Kernel System Standard", package: "linux-standard")
            ]
        ),
        .target(
            name: "Linux Kernel Event",
            dependencies: [
                .product(name: "Linux Kernel Event Standard", package: "linux-standard")
            ]
        ),
        .target(
            name: "Linux Kernel IO",
            dependencies: [
                .product(name: "Linux Kernel IO Standard", package: "linux-standard")
            ]
        ),
        .target(
            name: "Linux Kernel IO Uring",
            dependencies: [
                .product(name: "Linux Kernel IO Uring Standard", package: "linux-standard"),
                .product(name: "ISO 9945 Kernel Environment", package: "iso-9945"),
                .product(name: "POSIX Kernel", package: "posix"),
            ]
        ),

        .target(
            name: "Linux Kernel Process",
            dependencies: [
                .product(name: "Linux Kernel Process Standard", package: "linux-standard"),
                .product(name: "ISO 9945 Core", package: "iso-9945"),
                .product(name: "ISO 9945 Kernel File", package: "iso-9945"),
                .product(name: "Error", package: "error"),
            ]
        ),
        .target(
            name: "Linux Kernel Thread",
            dependencies: [
                .target(name: "Linux Kernel Process"),
                .product(name: "Linux Kernel System Standard", package: "linux-standard"),
                .product(name: "ISO 9945 Kernel Thread", package: "iso-9945"),
                .product(name: "ISO 9945 Kernel System", package: "iso-9945"),
                .product(name: "Error", package: "error"),
            ]
        ),
        .target(
            name: "Linux Kernel Random",
            dependencies: [
                .product(name: "Linux Kernel System Standard", package: "linux-standard"),
                .product(name: "Random", package: "random"),
            ]
        ),

        .target(
            name: "Linux Kernel",
            dependencies: [
                .target(name: "Linux Kernel File"),
                .target(name: "Linux Kernel Pipe"),
                .target(name: "Linux Kernel Socket"),
                .target(name: "Linux Kernel Memory"),
                .target(name: "Linux Kernel Descriptor"),
                .target(name: "Linux Kernel Futex"),
                .target(name: "Linux Kernel System"),
                .target(name: "Linux Kernel Event"),
                .target(name: "Linux Kernel IO"),
                .target(name: "Linux Kernel IO Uring"),
                .target(name: "Linux Kernel Process"),
                .target(name: "Linux Kernel Thread"),
                .target(name: "Linux Kernel Random"),

                .product(name: "POSIX Kernel", package: "posix"),
                .product(name: "ISO 9945 Kernel", package: "iso-9945"),
                .product(name: "ISO 9945 Core", package: "iso-9945"),
                .product(name: "ISO 9945 Kernel Thread", package: "iso-9945"),
            ]
        ),

        .target(
            name: "Linux Loader",
            dependencies: [
                .product(name: "Linux Loader Standard", package: "linux-standard")
            ]
        ),

        .target(
            name: "Linux Memory",
            dependencies: [
                .product(name: "Linux Memory Standard", package: "linux-standard")
            ]
        ),

        .target(
            name: "Linux System",
            dependencies: [
                .product(name: "Linux Kernel System Standard", package: "linux-standard")
            ]
        ),

        .target(
            name: "Linux Test Support",
            dependencies: [
                .target(name: "Linux Kernel"),
                .target(name: "Linux Loader"),
                .target(name: "Linux System"),
            ],
            path: "Tests/Support"
        ),

        .executableTarget(
            name: "linux-thread-stack-fixture",
            dependencies: [
                .target(name: "Linux Kernel Thread")
            ],
            path: "Tests/Fixture"
        ),

        .testTarget(
            name: "Linux Kernel Tests",
            dependencies: [
                .target(name: "linux-thread-stack-fixture"),
                .target(name: "Linux Kernel Process"),
                .target(name: "Linux Kernel Thread"),
                .target(name: "Linux Kernel Random"),
                .target(name: "Linux Kernel IO Uring"),
                .target(name: "Linux Test Support"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    let ecosystem: [SwiftSetting] = [
        .strictMemorySafety(),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .enableExperimentalFeature("Lifetimes"),
        .enableUpcomingFeature("InferIsolatedConformances"),
    ]

    let package: [SwiftSetting] = []

    target.swiftSettings = (target.swiftSettings ?? []) + ecosystem + package
}
