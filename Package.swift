import PackageDescription

let package = Package(
    name: "DesktopClock",
    targets: [
        .executableTarget(
            name: "DesktopClock",
            path: "Sources"),
    ],

    platforms: [.macOS(.v13)]
)
