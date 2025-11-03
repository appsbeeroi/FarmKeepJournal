import Combine
import RealmSwift

class Tab4ViewModel: ObservableObject {
    @Published var notificationsEnabled: Bool = NotificationSettingsModel.shared.notificationsEnabled {
        didSet {
            NotificationSettingsModel.shared.notificationsEnabled = notificationsEnabled
        }
    }
    @Published var showClearAlert: Bool = false
    @Published var showWebView: Bool = false

    func clearAllData() {
        do {
            let realm = try Realm()
            try realm.write {
                realm.deleteAll()
            }
        } catch {
            print("Tab4ViewModel: failed to clear Realm — \(error)")
        }
    }
}
