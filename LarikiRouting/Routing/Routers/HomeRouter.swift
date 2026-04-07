//
//  HomeRouter.swift
//  LarikiRouting
//
//  Created by Larik on 03.04.2026.
//

import SwiftUI

protocol HomeRouting: AnyObject {
    func showSettings()
    func presentSettingsPopup()
    func popToRoot()
}

@MainActor
@Observable
final class HomeRouter: HomeRouting, StackRouting {
    
    enum Route: Hashable {
        case settings
    }

    enum Sheet: Hashable, Identifiable {
        case settingsPopup
        
        var id: String {
            switch self {
            case .settingsPopup:
                return "settingsPopup"
            }
        }
    }
    
    var path = [Route]()
    var presentedSheet: Sheet?

    func showSettings() {
        path.append(.settings)
    }

    func presentSettingsPopup() {
        presentedSheet = .settingsPopup
    }

    func popToRoot() {
        path = []
    }
}
