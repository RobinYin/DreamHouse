//
//  Tab.swift
//  DreamHouse
//
//  Created by Robin on 2025/12/7.
//

import SwiftUI

enum Tab: String, Hashable, CaseIterable {
    
    case home
    case explore
    case profile
    
    var title: String {
        switch self {
        case .home:
            "Home"
        case .explore:
            "Explore"
        case .profile:
            "Profile"
        }
    }
    
    var icon: String {
        switch self {
        case .home:
            "house"
        case .explore:
            "magnifyingglass"
        case .profile:
            "person.crop.circle"        }
    }
    
    var key: String { self.rawValue }
     
    @ViewBuilder
    func rootView(_ router: Router) -> some View {
        switch self {
        case .home:
            HomeView(path: router.path(for: key))
        case .explore:
            ExploreView(path: router.path(for: key))
        case .profile:
            ProfileView(path: router.path(for: key))
        }
    }
}


