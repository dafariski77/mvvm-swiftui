//
//  AppRouter.swift
//  mvvm-swiftui
//
//  Created by Dafa Riski on 02/12/25.
//

import Foundation
import SwiftUI
internal import Combine

@MainActor
final class AppRouter: ObservableObject {
    
    @Published var path = NavigationPath()
    
    func push(_ route: AppRoute) {
        path.append(route)
    }

    func pop() {
        path.removeLast()
    }

    func replace(with route: AppRoute) {
        guard !path.isEmpty else {
            push(route)
            return
        }

        path.removeLast()
        path.append(route)
    }

    func reset(to route: AppRoute) {
        path = NavigationPath()
        path.append(route)
    }

    func reset() {
        path = NavigationPath()
    }
}
