//
//  DashboardView.swift
//  NewsApp
//
//  Created by Maciej Banaszyński on 19/11/2025.
//

import SwiftUI
import ComposableArchitecture

struct DashboardView: View {
    let store: StoreOf<DashboardReducer>
    
    var body: some View {
        WithViewStore(store, observe: { $0 }) { viewStore in
            TabView(
                selection: viewStore.binding(
                    get: { $0 },
                    send: DashboardAction.selectTab
                )
            ) {
                Text("Home Screen")
                    .tabItem { Label("Home", systemImage: "house") }
                    .tag(DashboardState.home)
                
                Text("Search Screen")
                    .tabItem { Label("Search", systemImage: "magnifyingglass") }
                    .tag(DashboardState.search)
                
                Text("Profile Screen")
                    .tabItem { Label("Profile", systemImage: "person") }
                    .tag(DashboardState.profile)
            }
        }
    }
}

#Preview {
    NavigationStack {
        DashboardView(
            store: Store(initialState: DashboardState.home) {
                DashboardReducer()
            }
        )
    }
}
