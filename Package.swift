// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "cordova-plugin-chromecast",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "cordova-plugin-chromecast", targets: ["cordova-plugin-chromecast"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor-swift-pm.git", from: "8.6.2"),
        .package(url: "https://github.com/googlecast/google-cast-ios-sdk.git", from: "4.8.6")
    ],
    targets: [
        .target(
            name: "cordova-plugin-chromecast",
            dependencies: [
                .product(name: "Cordova", package: "capacitor-swift-pm"),
                .product(name: "GoogleCastDynamic", package: "google-cast-ios-sdk")
            ],
            path: "src/ios",
            resources: [],
            publicHeadersPath: "."
        )
    ]
)
