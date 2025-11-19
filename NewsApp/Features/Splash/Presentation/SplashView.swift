//
//  SplashView.swift
//  NewsApp
//
//  Created by Maciej Banaszyński on 17/11/2025.
//

import SwiftUI
import ComposableArchitecture

struct SplashView: View {
    let store: StoreOf<SplashReducer>
    
    
    var body: some View {
        WithViewStore(store, observe: { $0 }) { viewStore in
            ZStack {
                VStack(spacing: 20) {
                    switch viewStore.state {
                    case .loading:
                        ProgressView()
                            .tint(.white)
                        Text("Loading…")
                            .font(.headline)
                    case .finished:
                        Text("Finished")
                            .font(.largeTitle)
                    case let .error(message):
                        Text("Error: \(message)")
                            .foregroundColor(.red)
                    }
                }
            }
            .task {
                viewStore.send(.onAppear)
            }
        }
    }
}

#Preview {
    NavigationStack {
        SplashView(
            store: Store(initialState: SplashState.loading) {
                SplashReducer()
            }
        )
    }
}
