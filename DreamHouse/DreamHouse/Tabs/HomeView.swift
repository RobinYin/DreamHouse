//
//  HomeView.swift
//  DreamHouse
//
//  Created by Robin on 2025/12/7.
//

import SwiftUI

struct HomeView:View {
    @Binding var path :NavigationPath
    
    var body: some View {
            VStack {
                Text("This is home page")
                    .font(.largeTitle)
                    .padding()
                Button("Go to Detail") {
                    path.append(HomeRoute.homeDetail)
                }
            }
            .navigationDestination(for: HomeRoute.self, destination: { route in
                switch route {
                case .homeDetail:
                    Text("Home Detail Page")
                        .font(.largeTitle)
                }
            })
            .navigationTitle("Home")
    }
}
