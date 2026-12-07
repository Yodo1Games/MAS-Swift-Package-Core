// swift-tools-version: 5.6
// Copyright © 2026 Yodo1 Games. All rights reserved.

import PackageDescription

let package = Package(
    name: "Yodo1MasCore",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "Yodo1MasCore", targets: ["Yodo1MasCoreTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/Yodo1Games/YDYThinking-SDK-Swift-Package.git", exact: "2.8.0-release.4"),
        .package(url: "https://github.com/GeoEdgeSDK/AppHarbrSDK.git", exact: "1.38.3"),
        .package(url: "https://github.com/googleads/swift-package-manager-google-user-messaging-platform.git", exact: "3.1.0"),
    ],
    targets: [
        // ==================== Yodo1MasCore ====================
        .target(
            name: "Yodo1MasCoreTarget",
            dependencies: [
                .target(name: "Yodo1MasCore"),
                .product(name: "GoogleUserMessagingPlatform", package: "swift-package-manager-google-user-messaging-platform"),
                .product(name: "AppHarbrSDK", package: "AppHarbrSDK"),
                .product(name: "YDYThinkingSDK", package: "YDYThinking-SDK-Swift-Package"),
            ],
            path: "Sources/Yodo1MasCoreTarget",
            resources: [.copy("Yodo1MasCore.bundle"), .copy("Yodo1MasCore.plist")]
        ),
        .binaryTarget(
            name: "Yodo1MasCore",
            url: "https://mas-artifacts.yodo1.com/5.0.0-beta.6/iOS/Pre/spm/Yodo1MasCore/Yodo1MasCore-5.0.0-beta.6.zip",
            checksum: "85b9caf6687c9acb1a8bf8b2f342056c19e86194e83343b11707d5d071baf503"
        ),
    ]
)
