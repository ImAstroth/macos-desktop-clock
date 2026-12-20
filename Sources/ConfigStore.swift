import SwiftUI

final class ConfigStore: ObservableObject{
    static let shared = ConfigStore()

    @Published var config = Config.load()

    func reload() {
        config = Config.load()
    }
}
