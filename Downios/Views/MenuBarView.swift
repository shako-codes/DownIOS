//
//  MenuBarView.swift
//  Downios
//
//  Created by gm_Shakh on 25/12/26.
//


import SwiftUI

struct MenuBarView: View {

    @ObservedObject var settings: DowniosSettings

    let openSettings: () -> Void
    let quitApp: () -> Void

    var body: some View {

        VStack(alignment: .leading, spacing: 18) {

            HStack {
                Image(systemName: "snowflake")
                    .font(.system(size: 22))
                    .foregroundStyle(.white)

                VStack(alignment: .leading, spacing: 2) {
                    Text("Downios")
                        .font(.headline)

                    Text("Every season, right on your Mac.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Circle()
                    .fill(settings.snowEnabled ? .green : .gray)
                    .frame(width: 8, height: 8)
            }

            Divider()

            Toggle("Snowfall", isOn: $settings.snowEnabled)

            VStack(alignment: .leading, spacing: 8) {
                Text("Intensity")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Picker("Intensity", selection: $settings.intensity) {
                    ForEach(
                        DowniosSettings.SnowIntensity.allCases
                    ) { intensity in
                        Text(intensity.rawValue)
                            .tag(intensity)
                    }
                }
                .pickerStyle(.segmented)
                .disabled(!settings.snowEnabled)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Wind")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Picker("Wind", selection: $settings.wind) {
                    ForEach(
                        DowniosSettings.WindStrength.allCases
                    ) { wind in
                        Text(wind.rawValue)
                            .tag(wind)
                    }
                }
                .pickerStyle(.segmented)
                .disabled(!settings.snowEnabled)
            }

            Divider()

            Button(action: openSettings) {
                Label("Settings", systemImage: "gearshape")
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .buttonStyle(.plain)

            Button(action: quitApp) {
                Label("Quit Downios", systemImage: "power")
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .buttonStyle(.plain)
            .foregroundStyle(.secondary)
        }
        .padding(18)
        .frame(width: 280)
        .background(Color(nsColor: .windowBackgroundColor))
    }
}
