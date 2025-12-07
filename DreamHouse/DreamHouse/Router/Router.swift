//
//  Router.swift
//  DreamHouse
//
//  Created by Robin on 2025/12/7.
//

import SwiftUI

final class Router: ObservableObject {

    @Published var paths: [String : NavigationPath] = [:]
    
    func path(for key:String) -> Binding<NavigationPath>{
        Binding {
            self.paths[key] ?? NavigationPath()
        } set: { newValue in
            self.paths[key] = newValue
        }

    }
    
    func reset(key: String){
        paths[key] = NavigationPath()
    }
    
    func push<Route: Hashable>(_ route: Route, to key: String) {
        var path = paths[key] ?? NavigationPath()
        path.append(route)
        paths[key] = path
    }

    func pop(key: String) {
        var path = paths[key] ?? NavigationPath()
        if !path.isEmpty {
            path.removeLast()
        }
        paths[key] = path
    }

    func popToRoot(key: String) {
        paths[key] = NavigationPath()
    }
}
