//
//  AppView.swift
//  DreamHouse
//
//  Created by Robin on 2025/12/7.
//

import SwiftUI

struct AppView: View {
    
    @State private var selectedTab: Tab = .home
    @StateObject private var router = Router()

    var body: some View {
        TabView(selection: $selectedTab) {
            ForEach(Tab.allCases, id: \.self) { tab in
                NavigationStack(path: router.path(for: tab.key)) {
                    tab.rootView(router)
                }
                .tabItem { Label(tab.title, systemImage: tab.icon) }
                .tag(tab)
            }
        }
    }
    
}



#Preview {
    AppView()
}
