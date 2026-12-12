// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorMlkitTranslation",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorMlkitTranslation",
            targets: ["TranslationPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/d-date/google-mlkit-swiftpm.git", exact: "9.0.4")
    ],
    targets: [
        .target(
            name: "TranslationPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "MLKitTranslate", package: "google-mlkit-swiftpm")
            ],
            path: "ios/Sources/TranslationPlugin",
            linkerSettings: [.unsafeFlags(["-ObjC"])])
    ]
)
