//
//  HomeRouter.swift
//  LarikiRouting
//
//  Created by Larik on 03.04.2026.
//

import SwiftUI

enum HomeRoute: Hashable {
    case settings
}

enum HomeSheet: Sheet {
    case settingsPopup
    
    var id: String {
        switch self {
        case .settingsPopup:
            return "settingsPopup"
        }
    }
}
    
protocol HomeRouter {
    func showSettings()
    func presentSettingsPopup()
    func showTrade()
}

extension AppRouter: HomeRouter {
    
    func showSettings() {
        path.append(HomeRoute.settings)
    }
    
    func presentSettingsPopup() {
        presentedSheet = HomeSheet.settingsPopup
    }
    
    func showTrade() {
        path = NavigationPath()
        selectedTab = .trade
    }
    
}

//final class HomeRouter {
//    enum Route: Hashable {
//        case settings
//    }
//
//    var path = NavigationPath()
//    var presentedSheet: Sheet?
//
//    enum Sheet: Identifiable, Hashable {
//        case settingsPopup
//
//        var id: String {
//            switch self {
//            case .settingsPopup:
//                return "settingsPopup"
//            }
//        }
//    }
//    
//    func showSettings() {
//        path.append(Route.settings)
//    }
//
//    func showTrade() {
//        popToRoot()
//    }
//    
//    func presentSettingsPopup() {
//        presentedSheet = .settingsPopup
//    }
//
//    func dismissSheet() {
//        presentedSheet = nil
//    }
//
//    func pop() {
//        guard !path.isEmpty else { return }
//        path.removeLast()
//    }
//
//    func popToRoot() {
//        path = NavigationPath()
//    }
//}
