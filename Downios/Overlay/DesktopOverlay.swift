//
//  DesktopOverlay.swift
//  Downios
//
//  Created by gm_Shakh on 25/12/26.
//




import Cocoa
import SwiftUI

@MainActor
final class DesktopOverlayController {

    private var windows: [NSWindow] = []

    private let settings: DowniosSettings

    init(settings: DowniosSettings) {
        self.settings = settings
    }

    func showSnow() {

        guard windows.isEmpty else { return }

        for screen in NSScreen.screens {

            let window = NSWindow(
                contentRect: screen.frame,
                styleMask: .borderless,
                backing: .buffered,
                defer: false
            )

            window.isOpaque = false
            window.backgroundColor = .clear
            window.hasShadow = false
            window.ignoresMouseEvents = true
            window.isReleasedWhenClosed = false

            window.level = NSWindow.Level(
                rawValue: Int(CGWindowLevelForKey(.desktopWindow)) + 1
            )

            window.collectionBehavior = [
                .canJoinAllSpaces,
                .stationary,
                .ignoresCycle
            ]

            window.contentView = NSHostingView(
                rootView: ZStack {
                    RainEffectView(settings: settings)
                    SnowEffectView(settings: settings)
                }
            )

            window.orderFrontRegardless()

            windows.append(window)
        }
    }
}
