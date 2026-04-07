//
//  MainTabCoordinatorView.swift
//  LarikiRouting
//
//  Created by Larik on 03.04.2026.
//

import SwiftUI

struct MainTabCoordinatorView: View {
    @Bindable var appRouter: AppRouter
    let dependencies: AppDependencies

    var body: some View {
        TabView(selection: $appRouter.selectedTab) {
            HomeCoordinatorView(
                router: appRouter.homeRouter,
                appRouter: appRouter,
                dependencies: dependencies
            )
            .tabItem { Label("Home", systemImage: "house") }
            .tag(AppRouter.Tab.home)
            
            TradeCoordinatorView(
                router: appRouter.tradeRouter,
                dependencies: dependencies
            )
            .tabItem { Label("Trade", systemImage: "arrow.left.arrow.right") }
            .tag(AppRouter.Tab.trade)
        }
    }
}
