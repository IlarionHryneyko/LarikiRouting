//
//  TradeRouter.swift
//  LarikiRouting
//
//  Created by Larik on 03.04.2026.
//

import SwiftUI

@Observable
final class TradeRouter {
    enum Route: Hashable {
        case instrument
    }

    var path = NavigationPath()
    var presentedSheet: Sheet?

    enum Sheet: Identifiable, Hashable {
        var id: String {
           ""
        }
    }
    
    func showInstrument() {
        path.append(Route.instrument)
    }

    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        path = NavigationPath()
    }
}
