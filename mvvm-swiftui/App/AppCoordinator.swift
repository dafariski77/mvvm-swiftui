//
//  AppCoordinator.swift
//  mvvm-swiftui
//
//  Created by Dafa Riski on 03/12/25.
//

import SwiftUI

enum AppRoute: Hashable {
    case onboarding
    case login
    case register
}

enum AppCoordinator {

    @ViewBuilder
    static func view(for route: AppRoute) -> some View {
        switch route {
            
        case .onboarding:
            OnboardingView()
            
        case .login:
            LoginView()
            
        case .register:
            RegisterView()
            
        }
    }
}
