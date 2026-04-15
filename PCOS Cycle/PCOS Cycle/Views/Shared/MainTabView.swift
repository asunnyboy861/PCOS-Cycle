import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            CycleView()
                .tabItem {
                    Label("Cycle", systemImage: "calendar")
                }
                .tag(0)

            SymptomView()
                .tabItem {
                    Label("Symptoms", systemImage: "heart.text.square")
                }
                .tag(1)

            LHTestView()
                .tabItem {
                    Label("LH Test", systemImage: "drop.fill")
                }
                .tag(2)

            ReportsView()
                .tabItem {
                    Label("Reports", systemImage: "chart.bar.doc.horizontal")
                }
                .tag(3)

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
                .tag(4)
        }
        .tint(Color.themeAccent)
    }
}