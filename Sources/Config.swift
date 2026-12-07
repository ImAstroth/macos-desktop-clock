import SwiftUI

struct Config {
    var fontSize: Double = 80
    var fontWeight: Font.Weight = .bold
    var fontDesign: Font.Design = .rounded
    var showSeconds: Bool = false
}



extension Config {
    static var fileUrl: URL {
        FileManager.default.homeDirectoryForCurrentUser
            .appendingPathComponent(".config/desktopclock/desktopclock.conf")
    }
}
