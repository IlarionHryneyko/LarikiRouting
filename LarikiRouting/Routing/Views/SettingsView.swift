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

@Observable
final class SettingsViewModel {
    private let dependencies: SettingsDependencies
    private let router: HomeRouter
    
    init(dependencies: SettingsDependencies, router: HomeRouter) {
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
