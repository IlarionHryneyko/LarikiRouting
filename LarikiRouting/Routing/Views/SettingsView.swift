//
//  SettingsView.swift
//  LarikiRouting
//
//  Created by Larik on 03.04.2026.
//

import SwiftUI

struct SettingsDependencies {
    let foo: String
}

extension AppDependencies {
    var settingsDependencies: SettingsDependencies {
        SettingsDependencies(
            foo: "Settings Dependencies"
        )
    }
}

protocol SettingsRouting: AnyObject {
    func showTrade()
}

@MainActor
final class SettingsRouter: SettingsRouting {
    private let homeRouter: HomeRouter
    private let appRouter: AppRouter

    init(homeRouter: HomeRouter, appRouter: AppRouter) {
        self.homeRouter = homeRouter
        self.appRouter = appRouter
    }

    func showTrade() {
        homeRouter.popToRoot()
        appRouter.switchTab(to: .trade)
    }
}

@MainActor
@Observable
final class SettingsViewModel {
    private let dependencies: SettingsDependencies
    private let router: SettingsRouting
    
    init(dependencies: SettingsDependencies, router: SettingsRouting) {
        self.dependencies = dependencies
        self.router = router
        
    }
    
    func doSmth() {
        print(dependencies.foo)
    }
    
    func goToTrade() {
        router.showTrade()
    }

}

struct SettingsView: View {

    @State var viewModel: SettingsViewModel
    
    var body: some View {
        VStack {
            Text("Settings View")
            
            Button("Go to Trade") {
                viewModel.goToTrade()
            }
        }
        .onAppear {
            viewModel.doSmth()
        }
    }
}
