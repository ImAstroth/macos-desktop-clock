import Foundation

let currentTime

currentTime.formatted(date: .ommited, time: .standart)

// infinitly update time
while !Task.isCancelled {
    currentTime = Date()

    try await Task.sleep(for: .seconds(1))
    print("\r\(currentTime)", terminator: "")
}
