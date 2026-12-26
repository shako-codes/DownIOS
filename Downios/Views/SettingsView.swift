import SwiftUI

struct SettingsView: View {
    @ObservedObject var settings: DowniosSettings
    var body: some View { Form { Section("Desktop effects") { Toggle("Enable snowfall", isOn: $settings.snowEnabled); Toggle("Enable rain", isOn: $settings.rainEnabled) }; Section("Motion") { Picker("Snow intensity", selection: $settings.intensity) { ForEach(DowniosSettings.SnowIntensity.allCases) { Text($0.rawValue).tag($0) } }; Picker("Wind strength", selection: $settings.wind) { ForEach(DowniosSettings.WindStrength.allCases) { Text($0.rawValue).tag($0) } }; Slider(value: $settings.animationSpeed, in: 0.35...2, step: 0.05) { Text("Animation speed") }; Slider(value: $settings.effectOpacity, in: 0.1...1) { Text("Effect opacity") } }; Section { Text("All controls are available from the Downios menu bar. No desktop widget is shown.").font(.caption).foregroundStyle(.secondary) } }.padding(20).frame(width: 460, height: 310) }
}
