import Foundation

final class NotificationSettingsModel {
    private let key = "notificationsEnabled"
    static let shared = NotificationSettingsModel()

    private init() {}

    var notificationsEnabled: Bool {
        get {
            UserDefaults.standard.bool(forKey: key)
        }
        set {
            UserDefaults.standard.set(newValue, forKey: key)
        }
    }
}
