import UserNotifications
import OSLog

final class NotificationService {
    static let shared = NotificationService()
    private let logger = Logger(subsystem: "com.pcos.cycle", category: "NotificationService")

    private init() {}

    func requestPermission() async -> Bool {
        do {
            let granted = try await UNUserNotificationCenter.current().requestAuthorization(
                options: [.alert, .sound, .badge]
            )
            logger.info("Notification permission: \(granted ? "granted" : "denied")")
            return granted
        } catch {
            logger.error("Notification permission error: \(error.localizedDescription)")
            return false
        }
    }

    func checkPermissionStatus() async -> UNAuthorizationStatus {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        return settings.authorizationStatus
    }

    func scheduleDailyReminder(hour: Int = 21, minute: Int = 0) {
        let content = UNMutableNotificationContent()
        content.title = "Time to Track"
        content.body = "How are you feeling today? Log your symptoms and stay on top of your health."
        content.sound = .default
        content.categoryIdentifier = "DAILY_TRACKING"

        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = minute

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(identifier: "daily-tracking-reminder", content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { [weak self] error in
            if let error {
                self?.logger.error("Failed to schedule daily reminder: \(error.localizedDescription)")
            }
        }
    }

    func cancelDailyReminder() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["daily-tracking-reminder"])
    }

    func isDailyReminderScheduled() async -> Bool {
        let requests = await UNUserNotificationCenter.current().pendingNotificationRequests()
        return requests.contains { $0.identifier == "daily-tracking-reminder" }
    }
}
