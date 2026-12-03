import Foundation

let currentTime

currentTime.formatted(date: .omitted, time: .standart)

// infinitly update time
while !Task.isCancelled {
    let currentTime = Date()
    let formattedTime = currentTime.formatted(date: .omitted, time: .standard)

    try await Task.sleep(for: .seconds(1))
    print("\r\(currentTime)", terminator: "")
    fflush(stdout)
}
