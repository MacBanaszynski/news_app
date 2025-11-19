//
//  SplashReducer.swift
//  NewsApp
//
//  Created by Maciej Banaszyński on 17/11/2025.
//
import Foundation
import ComposableArchitecture

@ObservableState
enum SplashState: Equatable {
    case loading
    case finished
    case error(String)
}

enum SplashAction: Equatable {
    case onAppear
    case finished
    case failed(String)
}


@Reducer
struct SplashReducer {
    var body: some Reducer<SplashState, SplashAction> {
        Reduce { state, action in
            switch action {
            case .onAppear:
                return .run { send in
                    try await Task.sleep(for: .seconds(1))
                    await send(.finished)
                }
                
            case .finished:
                state = .finished
                return .none
                
            case let .failed(message):
                state = .error(message)
                return .none
            }
        }
    }
}
