import PackageDescription
import Foundation

let package = Package(
    name: "DesktopClock",
    targets: [
        .executableTarget(
            name: "DesktopClock",
            path: "Sources"),
    ]
)
