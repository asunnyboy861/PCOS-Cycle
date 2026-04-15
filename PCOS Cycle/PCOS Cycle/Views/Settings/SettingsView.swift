import SwiftUI
import CoreData

struct SettingsView: View {
    @Environment(\.managedObjectContext) private var viewContext

    var body: some View {
        NavigationView {
            List {
                Section("App") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")
                            .foregroundColor(.secondary)
                    }
                }

                Section("Appearance") {
                    NavigationLink(destination: AppearanceSettings()) {
                        Label("Theme & Accent Color", systemImage: "paintpalette.fill")
                    }
                }

                Section("Notifications") {
                    NavigationLink(destination: NotificationSettings()) {
                        Label("Reminder Settings", systemImage: "bell.badge.fill")
                    }
                }

                Section("Data") {
                    NavigationLink(destination: DataManagementView()) {
                        Label("Data Management", systemImage: "externaldrive.fill")
                    }
                }

                Section("Support") {
                    NavigationLink(destination: ContactSupportView()) {
                        Label("Contact Support", systemImage: "envelope.fill")
                    }
                }

                Section("Legal") {
                    NavigationLink(destination: AboutView()) {
                        Label("About", systemImage: "info.circle.fill")
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}

struct AppearanceSettings: View {
    @State private var selectedTheme = ThemeManager.shared.selectedTheme
    @State private var selectedAccent = ThemeManager.shared.selectedAccent

    var body: some View {
        Form {
            Picker("Theme", selection: $selectedTheme) {
                ForEach(AppTheme.allCases) { theme in
                    HStack {
                        Image(systemName: theme.icon)
                        Text(theme.displayName)
                    }.tag(theme)
                }
            }
            .onChange(of: selectedTheme) { _, newValue in
                ThemeManager.shared.selectedTheme = newValue
            }

            Picker("Accent Color", selection: $selectedAccent) {
                ForEach(AccentTheme.allCases) { accent in
                    HStack {
                        Circle().fill(accent.accentColor).frame(width: 20, height: 20)
                        Text(accent.displayName)
                    }.tag(accent)
                }
            }
            .onChange(of: selectedAccent) { _, newValue in
                ThemeManager.shared.selectedAccent = newValue
            }
        }
        .navigationTitle("Appearance")
    }
}

struct DataManagementView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var showDeleteConfirmation = false

    var body: some View {
        Form {
            Button(action: exportData) {
                Label("Export Data (JSON)", systemImage: "square.and.arrow.up")
            }

            Button(role: .destructive, action: { showDeleteConfirmation = true }) {
                Label("Delete All Data", systemImage: "trash.fill")
            }
            .alert("Delete All Data?", isPresented: $showDeleteConfirmation) {
                Button("Cancel", role: .cancel) {}
                Button("Delete Everything", role: .destructive) {
                    PersistenceController.shared.deleteAll()
                }
            } message: {
                Text("This will permanently delete all your data. This action cannot be undone.")
            }
        }
        .navigationTitle("Data Management")
    }

    func exportData() {
        let pc = PersistenceController.shared
        let context = pc.container.viewContext
        let encoder = JSONEncoder()

        let cycleRequest: NSFetchRequest<CycleEntry> = CycleEntry.fetchRequest()
        let symptomRequest: NSFetchRequest<Symptom> = Symptom.fetchRequest()
        let lhRequest: NSFetchRequest<LHTestResult> = LHTestResult.fetchRequest()

        guard let cycles = try? context.fetch(cycleRequest),
              let symptoms = try? context.fetch(symptomRequest),
              let lhResults = try? context.fetch(lhRequest)
        else { return }

        let formatter = ISO8601DateFormatter()
        let exportDict: [String: [[String: String]]] = [
            "cycles": cycles.map {
                [
                    "id": $0.id?.uuidString ?? "",
                    "startDate": $0.startDate.map { formatter.string(from: $0) } ?? "",
                    "endDate": $0.endDate.map { formatter.string(from: $0) } ?? "",
                    "cycleLength": String($0.cycleLength),
                    "periodLength": String($0.periodLength),
                    "notes": $0.notes ?? ""
                ]
            },
            "symptoms": symptoms.map { [
                "id": $0.id?.uuidString ?? "",
                "type": $0.type ?? "",
                "severity": String($0.severity),
                "date": $0.date.map { formatter.string(from: $0) } ?? "",
                "notes": $0.notes ?? ""
            ] },
            "lhTests": lhResults.map { [
                "id": $0.id?.uuidString ?? "",
                "result": $0.result ?? "",
                "testDate": $0.testDate.map { formatter.string(from: $0) } ?? "",
                "notes": $0.notes ?? ""
            ] }
        ]

        if let jsonData = try? encoder.encode(exportDict) {
            let activityVC = UIActivityViewController(activityItems: [jsonData], applicationActivities: nil)

            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let rootVC = windowScene.windows.first?.rootViewController {
                rootVC.present(activityVC, animated: true)
            }
        }
    }
}

struct AboutView: View {
    var body: some View {
        List {
            Section("PCOS Cycle Tracker") {
                LabeledContent("Version", value: Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")
                LabeledContent("Build", value: Bundle.main.infoDictionary?[kCFBundleVersionKey as String] as? String ?? "1")
            }

            Section("Legal") {
                NavigationLink(destination: PrivacyPolicyView()) {
                    Label("Privacy Policy", systemImage: "lock.shield.fill")
                }
                NavigationLink(destination: MedicalDisclaimerView()) {
                    Label("Medical Disclaimer", systemImage: "cross.case.fill")
                }
            }

            Section("Open Source") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("This app incorporates code from:")
                        .font(.subheadline)
                    Text("• CycleOne by VoxDroid (MIT License)")
                        .font(.caption).foregroundColor(.secondary)
                }
            }
        }
        .navigationTitle("About")
    }
}

struct PrivacyPolicyView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Privacy Policy")
                    .font(.title.bold())

                Text("Last Updated: January 2025")
                    .font(.caption)
                    .foregroundColor(.secondary)

                Group {
                    Text("Data Collection")
                        .font(.headline)
                    Text("PCOS Cycle Tracker does not collect, store, or transmit any personal data to external servers. All data you enter is stored locally on your device only.")

                    Text("Data Storage")
                        .font(.headline)
                    Text("Your cycle tracking data, symptoms, and LH test results are stored exclusively in the local database on your device. We do not use any cloud services for data storage.")

                    Text("Third-Party Services")
                        .font(.headline)
                    Text("This app does not integrate with any third-party analytics, advertising, or tracking services. There are no cookies or tracking mechanisms.")

                    Text("Data Export")
                        .font(.headline)
                    Text("You may export your data for personal backup purposes. Exported data remains under your control and is not shared with us.")

                    Text("Your Rights")
                        .font(.headline)
                    Text("Since we do not collect any data, there is no data for us to share or delete. Your data remains entirely under your control on your device.")

                    Text("Contact")
                        .font(.headline)
                    Text("If you have questions about this privacy policy, please contact us through the App Store.")
                }
            }
            .padding()
        }
        .navigationTitle("Privacy Policy")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct MedicalDisclaimerView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Medical Disclaimer")
                    .font(.title.bold())

                Text("Last Updated: January 2025")
                    .font(.caption)
                    .foregroundColor(.secondary)

                Group {
                    Text("Not Medical Advice")
                        .font(.headline)
                    Text("PCOS Cycle Tracker is a data recording tool only. The information recorded in this app does not constitute medical advice, diagnosis, or treatment recommendations.")

                    Text("Consult Healthcare Providers")
                        .font(.headline)
                    Text("Always consult a qualified healthcare provider before making any medical decisions. Do not ignore professional medical advice or delay seeking it based on information in this app.")

                    Text("No Predictions")
                        .font(.headline)
                    Text("This app does not predict ovulation, fertile windows, or period dates. It only records the data you input and provides averages based on that historical data.")

                    Text("PCOS Management")
                        .font(.headline)
                    Text("Polycystic Ovary Syndrome (PCOS) is a medical condition that requires professional diagnosis and management. This app is not designed to diagnose, monitor, or treat PCOS.")

                    Text("Emergency Situations")
                        .font(.headline)
                    Text("If you experience severe symptoms or a medical emergency, contact emergency services or your healthcare provider immediately.")

                    Text("Data Accuracy")
                        .font(.headline)
                    Text("While we strive for accuracy in data recording, this app is provided 'as is' without warranties. We are not responsible for any errors or omissions in recorded data.")
                }
            }
            .padding()
        }
        .navigationTitle("Medical Disclaimer")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct NotificationSettings: View {
    @AppStorage("daily_reminder_enabled") private var dailyReminderEnabled = false
    @AppStorage("daily_reminder_hour") private var dailyReminderHour = 21
    @State private var permissionStatus: UNAuthorizationStatus = .notDetermined

    var body: some View {
        Form {
            Section {
                Toggle("Daily Tracking Reminder", isOn: $dailyReminderEnabled)
                    .onChange(of: dailyReminderEnabled) { _, newValue in
                        handleToggle(newValue)
                    }

                if dailyReminderEnabled {
                    Picker("Reminder Time", selection: $dailyReminderHour) {
                        ForEach(6...23, id: \.self) { hour in
                            Text(formatHour(hour)).tag(hour)
                        }
                    }
                    .onChange(of: dailyReminderHour) { _, newValue in
                        NotificationService.shared.cancelDailyReminder()
                        NotificationService.shared.scheduleDailyReminder(hour: newValue)
                    }
                }
            } header: {
                Text("Daily Reminder")
            } footer: {
                Text("Receive a gentle reminder to log your symptoms each day.")
            }

            Section {
                HStack {
                    Text("Permission Status")
                    Spacer()
                    Text(permissionText)
                        .foregroundColor(permissionColor)
                }
            } header: {
                Text("System Permissions")
            }
        }
        .navigationTitle("Notifications")
        .task { await refreshPermission() }
    }

    private func formatHour(_ hour: Int) -> String {
        let displayHour = hour > 12 ? hour - 12 : hour == 0 ? 12 : hour
        let period = hour >= 12 ? "PM" : "AM"
        return "\(displayHour):00 \(period)"
    }

    private func handleToggle(_ enabled: Bool) {
        Task {
            if enabled {
                let status = await NotificationService.shared.checkPermissionStatus()
                if status == .notDetermined {
                    let granted = await NotificationService.shared.requestPermission()
                    if !granted {
                        await MainActor.run { dailyReminderEnabled = false }
                        return
                    }
                } else if status == .denied {
                    await MainActor.run { dailyReminderEnabled = false }
                    await MainActor.run {
                        if let url = URL(string: UIApplication.openSettingsURLString) {
                            UIApplication.shared.open(url)
                        }
                    }
                    return
                }
                NotificationService.shared.scheduleDailyReminder(hour: dailyReminderHour)
            } else {
                NotificationService.shared.cancelDailyReminder()
            }
        }
    }

    private func refreshPermission() async {
        permissionStatus = await NotificationService.shared.checkPermissionStatus()
    }

    private var permissionText: String {
        switch permissionStatus {
        case .authorized, .provisional: return "Enabled"
        case .denied: return "Denied"
        case .notDetermined: return "Not Requested"
        case .ephemeral: return "Ephemeral"
        @unknown default: return "Unknown"
        }
    }

    private var permissionColor: Color {
        switch permissionStatus {
        case .authorized, .provisional: return .green
        case .denied: return .red
        default: return .secondary
        }
    }
}

#Preview {
    SettingsView()
}