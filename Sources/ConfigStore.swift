import SwiftUI

final class ConfigStore: ObservableObject{
    @Published var config = Config.load()

    func reload() {
        config = Config.load()
    }
}
