//
//  AppRouterView.swift
//  LarikiRouting
//
//  Created by Larik on 03.04.2026.
//

import SwiftUI

struct AppRouterView: View {
    @State private var appRouter = AppRouter()
    let appDependencies: AppDependencies
    
    var body: some View {
        switch appRouter.flow {
        case .auth:
            VStack {
                Text("Auth flow")
                Button("Login") {
                    appRouter.handleAuthState(isAuthenticated: true)
                }
            }
        case .main:
            MainTabCoordinatorView(
                appRouter: appRouter,
                dependencies: appDependencies
            )
        }
    }
}
