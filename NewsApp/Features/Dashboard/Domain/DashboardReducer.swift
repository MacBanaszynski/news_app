//
//  DashboardReducer.swift
//  NewsApp
//
//  Created by Maciej Banaszyński on 19/11/2025.
//

import ComposableArchitecture

@ObservableState
enum DashboardState: Equatable {
    case home
    case search
    case profile
}

enum DashboardAction: Equatable {
    case selectTab(DashboardState)
}

@Reducer
struct DashboardReducer{
    var body: some Reducer<DashboardState, DashboardAction> {
        Reduce {state, action in
            switch action {
            case .selectTab(let tab):
                state = tab
                return .none
            }
        }
    }
}
