//
//  TradeView.swift
//  LarikiRouting
//
//  Created by Larik on 03.04.2026.
//

import SwiftUI

struct TradeDependencies {
    let foo: String
}

extension AppDependencies {
    var tradeDependencies: TradeDependencies {
        TradeDependencies(
            foo: "Trade Dependencies"
        )
    }
}

@MainActor
@Observable
final class TradeViewModel {
    private let dependencies: TradeDependencies
    private let router: TradeRouting
    
    init(dependencies: TradeDependencies, router: TradeRouting) {
        self.dependencies = dependencies
        self.router = router
        
    }
    
    func doSmth() {
        print(dependencies.foo)
    }

}

struct TradeView: View {

    @State var viewModel: TradeViewModel
    
    var body: some View {
        Text("Trade Tab")
            .onAppear(perform: viewModel.doSmth)
    }
}
