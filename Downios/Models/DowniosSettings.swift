//
//  DowniosSettings.swift
//  Downios
//
//  Created by gm_Shakh on 25/12/26.
//



import SwiftUI
import Combine

@MainActor
final class DowniosSettings: ObservableObject {

    enum SnowIntensity: String, CaseIterable, Identifiable {
        case light = "Light"
        case medium = "Medium"
        case heavy = "Heavy"

        var id: String { rawValue }

        var particleCount: Int {
            switch self {
            case .light: return 100
            case .medium: return 220
            case .heavy: return 400
            }
        }
    }

    enum WindStrength: String, CaseIterable, Identifiable {
        case calm = "Calm"
        case normal = "Normal"
        case strong = "Strong"

        var id: String { rawValue }

        var multiplier: CGFloat {
            switch self {
            case .calm: return 0.4
            case .normal: return 1.0
            case .strong: return 2.0
            }
        }
    }

    @Published var snowEnabled = true
    @Published var intensity: SnowIntensity = .medium
    @Published var wind: WindStrength = .normal
}
