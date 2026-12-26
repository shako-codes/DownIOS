import SwiftUI

struct MenuBarView: View {
    @ObservedObject var settings: DowniosSettings
    let openSettings: () -> Void; let quitApp: () -> Void
    var body: some View { VStack(alignment: .leading, spacing: 14) {
        HStack { Image(systemName: "cloud.snow.fill").font(.title2); VStack(alignment: .leading) { Text("Downios").font(.headline); Text("Snow and rain for your desktop.").font(.caption).foregroundStyle(.secondary) }; Spacer(); Circle().fill(settings.snowEnabled || settings.rainEnabled ? .green : .gray).frame(width: 8, height: 8) }
        Divider(); Toggle("Snowfall", isOn: $settings.snowEnabled); Toggle("Rain", isOn: $settings.rainEnabled)
        Picker("Snow intensity", selection: $settings.intensity) { ForEach(DowniosSettings.SnowIntensity.allCases) { Text($0.rawValue).tag($0) } }.disabled(!settings.snowEnabled)
        Picker("Wind", selection: $settings.wind) { ForEach(DowniosSettings.WindStrength.allCases) { Text($0.rawValue).tag($0) } }.disabled(!settings.snowEnabled && !settings.rainEnabled)
        Divider(); Button("Settings…", action: openSettings); Button("Quit Downios", action: quitApp).foregroundStyle(.secondary)
    }.padding(16).frame(width: 280).background(Color(nsColor: .windowBackgroundColor)) }
}
