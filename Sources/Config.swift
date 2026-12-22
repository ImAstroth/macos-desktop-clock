import SwiftUI

// main config settings
struct Config {
    var fontSize: Double = 80
    var fontFamily: String? = nil
    var fontWeight: Font.Weight = .bold
    var fontDesign: Font.Design = .rounded
    var showSeconds: Bool = false
}

// config loader
extension Config {
    static func load() -> Config {
        let text = (try? String(contentsOf: fileURL, encoding: .utf8)) ?? ""
        return Config(text: text)
    }
}

// default config
extension Config {
    static let defaultConfig =
    """
    # Desktop Clock config
    # Lines are "key value". Lines starting with # are ignored.

    # Size of the clock text
    font_size 175

    # thin, light, regular, medium, semibold, bold, heavy, black
    font_weight bold

    # true or false
    show_seconds true
    """
}

// config file managment
extension Config {
    static func openConfig() {
        let url = Config.fileURL

        if FileManager.default.fileExists(atPath: url.path) {
            NSWorkspace.shared.open(url)
            return
        }

        NSApp.activate(ignoringOtherApps: true)

        let alert = NSAlert()
        alert.messageText = "Config File Missing"
        alert.informativeText = "No config file was found at:\n\(url.path)\n\nWould you like to create a default one?"
        alert.alertStyle = .informational
        alert.addButton(withTitle: "Create")
        alert.addButton(withTitle: "Cancel")

        if alert.runModal() == .alertFirstButtonReturn {
            Config.createAndOpenConfig(at: url)
        }
    }

    static func createAndOpenConfig(at url: URL) {
        do {
            try FileManager.default.createDirectory(
                at: url.deletingLastPathComponent(),
                withIntermediateDirectories: true
            )

            try Config.defaultConfig.write(to: url, atomically: false, encoding: .utf8)

            ConfigStore.shared.reload()
            NSWorkspace.shared.open(url)
        } catch {
            let errorAlert = NSAlert(error: error)
            errorAlert.runModal()
        }
    }
}

// parser
extension Config {
    static func parseLines(_ text: String) -> [String: String] {
        var result: [String: String] = [:]

        for line in text.split(whereSeparator: \.isNewline) {
            let trimmed = line.trimmingCharacters(in: .whitespaces)

            // skip empty lines and comments
            if trimmed.isEmpty || trimmed.hasPrefix("#") { continue }

            // split on the first run of whitespace "font_size 100"
            let parts = trimmed.split(separator: " ", maxSplits: 1)
            if parts.count == 2 {
                let key = String(parts[0])
                let value = parts[1].trimmingCharacters(in: .whitespaces)
                result[key] = value
            }
        }

        return result
    }
}

// values setter
extension Config {
    init(text: String) {
        self.init() // start with all defaults

        let values = Config.parseLines(text)

        if let raw = values["font_size"], let number = Double(raw) {
            fontSize = number
        }

        if let raw = values["show_seconds"] {
            showSeconds = (raw == "true")
        }

        if let raw = values["font_weight"], let weight = Config.weight(from: raw) {
            fontWeight = weight
        }

        if let raw = values["font_family"] {
            fontFamily = family
        }
    }
}

// font weight extension
extension Config {
    static func weight(from name: String) -> Font.Weight? {
        switch name.lowercased() {
        case "ultralight": return .ultraLight
        case "thin":       return .thin
        case "light":      return .light
        case "regular":    return .regular
        case "medium":     return .medium
        case "semibold":   return .semibold
        case "bold":       return .bold
        case "heavy":      return .heavy
        case "black":      return .black
        default:           return nil
        }
    }
}

// font family builder
extension Config {
    var font: Font {
        if let family = fontFamily {
            return .custom(fontFamily, size: fontSize).weight(fontWeight)
        }
        else {
            return .system(size: fontSize, weight: fontWeight, design: fontDesign)
        }
    }
}

// config path URL
extension Config {
    static var fileURL: URL {
        FileManager.default.homeDirectoryForCurrentUser
            .appendingPathComponent(".config/desktopclock/desktopclock.conf")
    }
}
