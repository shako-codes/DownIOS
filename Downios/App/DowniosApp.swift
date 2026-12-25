//
//  DowniosApp.swift
//  Downios
//
//  Created by gm_Shakh on 25/12/26.
//



import SwiftUI

@main
struct DowniosApp: App {

    @NSApplicationDelegateAdaptor(AppDelegate.self)
    var appDelegate

    var body: some Scene {
        Settings {
            EmptyView()
        }
    }
}
