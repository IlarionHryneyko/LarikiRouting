//
//  HomeCoordinatorView.swift
//  LarikiRouting
//
//  Created by Larik on 03.04.2026.
//

import SwiftUI

struct HomeCoordinatorView: View {
    @Bindable var router: HomeRouter
    let appRouter: AppRouter
    let dependencies: AppDependencies
    
    var body: some View {
        NavigationStack(path: $router.path) {
            HomeView(
                viewModel: HomeViewModel(
                    dependencies: dependencies.homeDependencies,
                    router: router
                )
            )
            .navigationDestination(for: HomeRouter.Route.self) { route in
                switch route {
                case .settings:
                    SettingsView(
                        viewModel: SettingsViewModel(
                            dependencies: dependencies.settingsDependencies,
                            router: SettingsRouter(
                                homeRouter: router,
                                appRouter: appRouter
                            )
                        )
                    )

                }
            }
            .sheet(item: $router.presentedSheet) { sheet in
                switch sheet {
                case .settingsPopup:
                    Text("Settings Popup")
                }
            }
        }
    }
}
