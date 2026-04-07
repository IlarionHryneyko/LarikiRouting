//
//  HomeView.swift
//  CoinPrime
//
//  Created by Ilarion on 09.09.2025.
//

import SwiftUI

struct HomeDependencies {
    let foo: String
}

extension AppDependencies {
    var homeDependencies: HomeDependencies {
        HomeDependencies(
            foo: "Home Dependencies"
        )
    }
}

@MainActor
@Observable
final class HomeViewModel {
    private let dependencies: HomeDependencies
    private let router: HomeRouting
    
    init(dependencies: HomeDependencies, router: HomeRouting) {
        self.dependencies = dependencies
        self.router = router
        
    }
    
    func doSmth() {
        print(dependencies.foo)
    }
    
    func goToSettings() {
        router.showSettings()
    }

}

struct HomeView: View {

    @State var viewModel: HomeViewModel
    
    var body: some View {
        VStack {
            Text("Home Tab")
            
            Button("Go to Settings") {
                viewModel.goToSettings()
            }
        }
        .onAppear {
            viewModel.doSmth()
        }
        
    }
}
