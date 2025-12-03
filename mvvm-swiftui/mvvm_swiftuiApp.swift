//
//  mvvm_swiftuiApp.swift
//  mvvm-swiftui
//
//  Created by Dafa Riski on 02/12/25.
//

import SwiftUI

@main
struct mvvm_swiftuiApp: App {
    @StateObject private var router = AppRouter()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack (path: $router.path) {
                OnboardingView()
                    .navigationDestination(for: AppRoute.self) { route in
                        AppCoordinator.view(for: route)
                    }
            }.environmentObject(router)
        }
    }
}
