//
//  TradeRouter.swift
//  LarikiRouting
//
//  Created by Larik on 03.04.2026.
//

import SwiftUI

protocol TradeRouting: AnyObject {
    func showInstrument()
    func popToRoot()
}

@MainActor
@Observable
final class TradeRouter: TradeRouting, StackRouting {
    
    enum Route: Hashable {
        case instrument
    }
    
    var path = [Route]()

    func showInstrument() {
        path.append(.instrument)
    }

    func popToRoot() {
        path = []
    }
}
