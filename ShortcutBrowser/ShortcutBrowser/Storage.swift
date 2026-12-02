import Foundation

enum Storage {

    private enum Key {
        static let homeURL = "homeURL"
        static let lastURL = "lastURL"
        static let scrolls = "scrolls"
    }

    private static let defaults = UserDefaults.standard

    static var homeURL: URL? {
        get {
            guard let value = defaults.string(forKey: Key.homeURL) else { return nil }
            return URL(string: value)
        }
        set { defaults.set(newValue?.absoluteString, forKey: Key.homeURL) }
    }

    static var lastURL: URL? {
        get {
            guard let value = defaults.string(forKey: Key.lastURL) else { return nil }
            return URL(string: value)
        }
        set { defaults.set(newValue?.absoluteString, forKey: Key.lastURL) }
    }

    static func scroll(for url: URL) -> CGFloat {
        let values = defaults.dictionary(forKey: Key.scrolls) as? [String: Double] ?? [:]
        return CGFloat(values[url.absoluteString] ?? 0)
    }

    static func setScroll(_ offset: CGFloat, for url: URL) {
        var values = defaults.dictionary(forKey: Key.scrolls) as? [String: Double] ?? [:]
        values[url.absoluteString] = Double(offset)
        defaults.set(values, forKey: Key.scrolls)
    }
}
