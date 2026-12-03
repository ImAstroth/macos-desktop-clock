import Foundation

let currentTime = Date()

currentTime.formatted(date: .ommited, time: .standart)

// infinitly update time
while !Task.isCancelled {
    try await Task.sleep(for: .seconds(1))
    print("\r\(currentTime)", terminator: "")
}
