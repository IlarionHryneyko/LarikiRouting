//
//  AppRouter.swift
//  LarikiRouting
//
//  Created by Larik on 03.04.2026.
//

import SwiftUI

protocol Sheet: Hashable, Identifiable {
    
}

@Observable
final class AppRouter {
    enum Flow {
        case auth
        case main
    }

    enum Tab: Hashable {
        case home
        case markets
        case trade
        case wallet
        case profile
    }
    
        var path = NavigationPath()
    var presentedSheet: (any Sheet)?


    var flow: Flow = .main
    var selectedTab: Tab = .home

    let authRouter = AuthRouter()
    
//    let homeRouter = HomeRouter()
    
    let tradeRouter = TradeRouter()

    func handleAuthState(isAuthenticated: Bool) {
        flow = isAuthenticated ? .main : .auth
    }

    func openTradeTab() {
        selectedTab = .trade
    }
}

#Preview {
    var dependencies = AppDependencies()
    
    AppRouterView(appDependencies: dependencies)
}
