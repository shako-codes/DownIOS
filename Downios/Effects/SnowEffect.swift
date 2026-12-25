//
//  SnowEffect.swift
//  Downios
//
//  Created by gm_Shakh on 25/12/26.
//




import SwiftUI

struct Snowflake {

    let x: CGFloat
    let startY: CGFloat
    let radius: CGFloat
    let speed: CGFloat
    let drift: CGFloat
    let phase: CGFloat
    let opacity: Double
    let rotation: CGFloat

    static func generate(count: Int) -> [Snowflake] {

        (0..<count).map { _ in

            Snowflake(
                x: .random(in: 0...1),
                startY: .random(in: 0...1),
                radius: .random(in: 0.7...4),
                speed: .random(in: 18...90),
                drift: .random(in: 5...35),
                phase: .random(in: 0...6.28),
                opacity: .random(in: 0.25...0.85),
                rotation: .random(in: 0...6.28)
            )
        }
    }
}

struct SnowEffectView: View {

    @ObservedObject var settings: DowniosSettings

    @State private var snowflakes: [Snowflake] = []

    var body: some View {

        TimelineView(
            .animation(
                minimumInterval: 1.0 / 30.0,
                paused: !settings.snowEnabled
            )
        ) { timeline in

            Canvas { context, size in

                guard settings.snowEnabled else { return }

                let time = timeline.date.timeIntervalSinceReferenceDate

                let wind = (
                    sin(time * 0.18) * 22
                    + sin(time * 0.43) * 8
                ) * settings.wind.multiplier

                for flake in snowflakes {

                    let height = size.height

                    let progress = (
                        flake.startY * height
                        + time * Double(flake.speed)
                    ).truncatingRemainder(
                        dividingBy: Double(height + 30)
                    )

                    let y = progress - 15

                    let x = flake.x * size.width
                        + sin(time * 0.55 + Double(flake.phase))
                        * flake.drift
                        + wind * (flake.radius / 4)

                    let rect = CGRect(
                        x: x,
                        y: y,
                        width: flake.radius * 2,
                        height: flake.radius * 2
                    )

                    context.opacity = flake.opacity

                    context.fill(
                        Path(ellipseIn: rect),
                        with: .color(.white)
                    )
                }
            }
        }
        .onAppear {
            regenerateSnow()
        }
        .onChange(of: settings.intensity) { _, _ in
            regenerateSnow()
        }
        .allowsHitTesting(false)
        .ignoresSafeArea()
    }

    private func regenerateSnow() {

        snowflakes = Snowflake.generate(
            count: settings.intensity.particleCount
        )
    }
}
