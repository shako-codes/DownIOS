//
//  AppDelegate.swift
//  Downios
//
//  Created by gm_Shakh on 25/12/26.
//



import Cocoa
import SwiftUI

@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {

    private let settings = DowniosSettings()

    private var overlayController: DesktopOverlayController?

    private var statusItem: NSStatusItem?
    private var popover: NSPopover?
    private var settingsWindow: NSWindow?

    func applicationDidFinishLaunching(_ notification: Notification) {

        NSApp.setActivationPolicy(.accessory)

        overlayController = DesktopOverlayController(
            settings: settings
        )

        overlayController?.showSnow()

        setupMenuBar()
    }

    private func setupMenuBar() {

        statusItem = NSStatusBar.system.statusItem(
            withLength: NSStatusItem.squareLength
        )

        if let button = statusItem?.button {

            button.image = NSImage(
                systemSymbolName: "snowflake",
                accessibilityDescription: "Downios"
            )

            button.action = #selector(togglePopover)
            button.target = self
        }

        let popover = NSPopover()

        popover.behavior = .transient
        popover.contentSize = NSSize(width: 316, height: 340)

        popover.contentViewController = NSHostingController(
            rootView: MenuBarView(
                settings: settings,
                openSettings: { [weak self] in
                    self?.openSettings()
                },
                quitApp: {
                    NSApp.terminate(nil)
                }
            )
        )

        self.popover = popover
    }

    @objc private func togglePopover() {

        guard let button = statusItem?.button,
              let popover = popover else {
            return
        }

        if popover.isShown {
            popover.performClose(nil)
        } else {
            popover.show(
                relativeTo: button.bounds,
                of: button,
                preferredEdge: .minY
            )
        }
    }

    private func openSettings() {

        popover?.performClose(nil)

        if let settingsWindow = settingsWindow {

            settingsWindow.makeKeyAndOrderFront(nil)
            NSApp.activate(ignoringOtherApps: true)
            return
        }

        let window = NSWindow(
            contentRect: NSRect(
                x: 0,
                y: 0,
                width: 460,
                height: 310
            ),
            styleMask: [
                .titled,
                .closable,
                .miniaturizable
            ],
            backing: .buffered,
            defer: false
        )

        window.title = "Downios Settings"
        window.center()
        window.isReleasedWhenClosed = false

        window.contentView = NSHostingView(
            rootView: SettingsView(settings: settings)
        )

        settingsWindow = window

        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }

}
