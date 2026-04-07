//
//  TradeCoordinatorView.swift
//  LarikiRouting
//
//  Created by Larik on 03.04.2026.
//

import SwiftUI

struct TradeCoordinatorView: View {
    @Bindable var router: TradeRouter
    let dependencies: AppDependencies
    
    var body: some View {
        NavigationStack(path: $router.path) {
            TradeView(
                viewModel: TradeViewModel(
                    dependencies: dependencies.tradeDependencies,
                    router: router
                )
            )
            .navigationDestination(for: TradeRouter.Route.self) { route in
                switch route {
                case .instrument:
                    Text("Instrument")
                }
            }
        }
    }
}
