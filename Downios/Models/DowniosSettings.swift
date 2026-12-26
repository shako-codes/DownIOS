import SwiftUI
import Combine

@MainActor
final class DowniosSettings: ObservableObject {
    enum SnowIntensity: String, CaseIterable, Identifiable { case light = "Light", medium = "Medium", heavy = "Heavy"; var id: String { rawValue }; var particleCount: Int { self == .light ? 100 : self == .medium ? 220 : 400 } }
    enum WindStrength: String, CaseIterable, Identifiable { case calm = "Calm", normal = "Normal", strong = "Strong"; var id: String { rawValue }; var multiplier: CGFloat { self == .calm ? 0.4 : self == .normal ? 1 : 2 } }
    private let defaults = UserDefaults.standard
    @Published var snowEnabled: Bool { didSet { defaults.set(snowEnabled, forKey: "snowEnabled") } }
    @Published var rainEnabled: Bool { didSet { defaults.set(rainEnabled, forKey: "rainEnabled") } }
    @Published var intensity: SnowIntensity { didSet { defaults.set(intensity.rawValue, forKey: "intensity") } }
    @Published var wind: WindStrength { didSet { defaults.set(wind.rawValue, forKey: "wind") } }
    @Published var animationSpeed: Double { didSet { defaults.set(animationSpeed, forKey: "animationSpeed") } }
    @Published var effectOpacity: Double { didSet { defaults.set(effectOpacity, forKey: "effectOpacity") } }
    init() { snowEnabled = defaults.object(forKey: "snowEnabled") as? Bool ?? true; rainEnabled = defaults.object(forKey: "rainEnabled") as? Bool ?? false; intensity = SnowIntensity(rawValue: defaults.string(forKey: "intensity") ?? "") ?? .medium; wind = WindStrength(rawValue: defaults.string(forKey: "wind") ?? "") ?? .normal; animationSpeed = defaults.object(forKey: "animationSpeed") as? Double ?? 1; effectOpacity = defaults.object(forKey: "effectOpacity") as? Double ?? 0.7 }
}
