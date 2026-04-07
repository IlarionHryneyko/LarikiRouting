//
//  AppRouter.swift
//  LarikiRouting
//
//  Created by Larik on 03.04.2026.
//

import SwiftUI

protocol AppRouting: AnyObject {
    func switchTab(to tab: AppRouter.Tab, resetCurrentTab: Bool)
}

@MainActor
@Observable
final class AppRouter {
    enum Flow {
        case auth
        case main
    }

    enum Tab: Hashable {
        case home
//        case markets
        case trade
//        case wallet
//        case profile
    }
    
    var flow: Flow = .main
    var selectedTab: Tab = .home
    
    let homeRouter = HomeRouter()
    let tradeRouter = TradeRouter()

    func handleAuthState(isAuthenticated: Bool) {
        flow = isAuthenticated ? .main : .auth
    }

    func switchTab(to tab: Tab, resetCurrentTab: Bool = false) {
        if resetCurrentTab {
            router(for: selectedTab).popToRoot()
        }

        selectedTab = tab
    }
    
    private func router(for tab: Tab) -> any StackRouting {
        switch tab {
        case .home: homeRouter
        case .trade: tradeRouter
//        case .markets: marketsRouter
//        case .wallet: walletRouter
//        case .profile: profileRouter
        }
    }

   
}

protocol StackRouting: AnyObject {
    func popToRoot()
}

extension AppRouter: AppRouting {}

#Preview {
    let dependencies = AppDependencies()
    
    AppRouterView(appDependencies: dependencies)
}
