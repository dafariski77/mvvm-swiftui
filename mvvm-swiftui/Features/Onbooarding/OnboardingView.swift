//
//  OnboardingView.swift
//  mvvm-swiftui
//
//  Created by Dafa Riski on 03/12/25.
//

import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var router: AppRouter
    
    var body: some View {
        Text("Onboarding 22")
        
        Button("Login") {
            router.push(.login)
        }
    }
}

#Preview {
    OnboardingView()
}
