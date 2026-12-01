// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Scotch",
    platforms: [.macOS(.v14)],
    targets: [
        // UI を持たない注釈モデルと描画ロジック。テストはここに書く
        .target(name: "ScotchCore"),
        .executableTarget(
            name: "Scotch",
            dependencies: ["ScotchCore"]
        ),
        .testTarget(
            name: "ScotchCoreTests",
            dependencies: ["ScotchCore"]
        ),
    ]
)
