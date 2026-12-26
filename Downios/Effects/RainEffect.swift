import SwiftUI

struct RainEffectView: View {
    @ObservedObject var settings: DowniosSettings
    var body: some View { TimelineView(.animation(minimumInterval: 1.0 / 30.0, paused: !settings.rainEnabled)) { timeline in Canvas { context, size in
        guard settings.rainEnabled else { return }
        let time = timeline.date.timeIntervalSinceReferenceDate * settings.animationSpeed
        context.opacity = settings.effectOpacity
        for index in 0..<180 { let x = CGFloat((index * 59) % 1000) / 1000 * size.width; let offset = CGFloat((index * 71) % 1000) / 1000 * size.height; let y = (offset + time * 290).truncatingRemainder(dividingBy: size.height + 20) - 10; var drop = Path(); drop.move(to: CGPoint(x: x, y: y)); drop.addLine(to: CGPoint(x: x - 3 * settings.wind.multiplier, y: y + 15)); context.stroke(drop, with: .color(.white.opacity(0.55)), lineWidth: 1) }
    }.allowsHitTesting(false).ignoresSafeArea() } }
}
