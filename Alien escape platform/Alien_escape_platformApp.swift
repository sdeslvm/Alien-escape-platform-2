//
//  Alien_escape_platformApp.swift
//  Alien escape platform


import SwiftUI

@main
struct Alien_escape_platformApp: App {
    
    
    @UIApplicationDelegateAdaptor(AlienEscapeAppDelegate.self) private var appDelegate
    
    
    
    
    
    
    var body: some Scene {
        WindowGroup {
            AlienEscapeGameInitialView()
        }
    }
}

