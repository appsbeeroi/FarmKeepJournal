import Foundation
import UserNotifications

final class NotificationService {
    static let shared = NotificationService()

    private init() {}

    func requestAuthorization(completion: ((Bool) -> Void)? = nil) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            DispatchQueue.main.async {
                completion?(granted)
            }
        }
    }

    func scheduleNotification(title: String, body: String, after seconds: TimeInterval, identifier: String = UUID().uuidString) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: seconds, repeats: false)
        let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("NotificationService: error scheduling notification — \(error)")
            }
        }
    }

    func removeAllNotifications() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
        UNUserNotificationCenter.current().removeAllDeliveredNotifications()
    }
}

extension NotificationService {
    func scheduleDailyAnimalNotifications() {
        scheduleRepeatingNotification(
            title: "Feeding",
            body: "Time to feed your animals.",
            hour: 8,
            minute: 0,
            identifier: "feeding_notification"
        )
        scheduleRepeatingNotification(
            title: "Cleaning",
            body: "Don't forget to clean the stall for your animals.",
            hour: 13,
            minute: 0,
            identifier: "cleaning_notification"
        )
        scheduleRepeatingNotification(
            title: "Milking",
            body: "Time to milk your animals.",
            hour: 18,
            minute: 0,
            identifier: "milking_notification"
        )
        scheduleRepeatingNotification(
            title: "Check Water",
            body: "Make sure your animals have fresh water.",
            hour: 10,
            minute: 30,
            identifier: "water_notification"
        )
        scheduleRepeatingNotification(
            title: "Health Check",
            body: "Time for a quick health check of your animals.",
            hour: 16,
            minute: 45,
            identifier: "health_check_notification"
        )
    }

    func scheduleRepeatingNotification(title: String, body: String, hour: Int, minute: Int, identifier: String) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default

        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = minute

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("NotificationService: error scheduling notification — \(error)")
            }
        }
    }
}
