//
//  SettingsView.swift
//  Downios
//
//  Created by gm_Shakh on 25/12/26.
//


import SwiftUI

struct SettingsView: View {

    @ObservedObject var settings: DowniosSettings

    var body: some View {

        TabView {

            generalSettings
                .tabItem {
                    Label("General", systemImage: "gearshape")
                }

            weatherSettings
                .tabItem {
                    Label("Weather", systemImage: "cloud.snow")
                }

            appearanceSettings
                .tabItem {
                    Label("Appearance", systemImage: "paintpalette")
                }

            aboutSettings
                .tabItem {
                    Label("About", systemImage: "info.circle")
                }
        }
        .padding(20)
        .frame(width: 560, height: 380)
    }

    private var generalSettings: some View {

        Form {
            Section("General") {

                Toggle(
                    "Enable snowfall",
                    isOn: $settings.snowEnabled
                )

                Text("Downios runs quietly in your menu bar.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var weatherSettings: some View {

        Form {
            Section("Snowfall") {

                Picker("Intensity", selection: $settings.intensity) {
                    ForEach(
                        DowniosSettings.SnowIntensity.allCases
                    ) { intensity in
                        Text(intensity.rawValue)
                            .tag(intensity)
                    }
                }

                Picker("Wind strength", selection: $settings.wind) {
                    ForEach(
                        DowniosSettings.WindStrength.allCases
                    ) { wind in
                        Text(wind.rawValue)
                            .tag(wind)
                    }
                }
            }

            Section("Weather") {
                Text("Automatic weather detection is coming soon.")
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var appearanceSettings: some View {

        Form {
            Section("Appearance") {

                Text("Snow animation settings")

                Text("More visual customization options are coming soon.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var aboutSettings: some View {

        VStack(spacing: 12) {

            Image(systemName: "snowflake")
                .font(.system(size: 48))
                .foregroundStyle(.white)

            Text("Downios")
                .font(.title.bold())

            Text("Every season, right on your Mac.")
                .foregroundStyle(.secondary)

            Text("Version 0.3.0")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
