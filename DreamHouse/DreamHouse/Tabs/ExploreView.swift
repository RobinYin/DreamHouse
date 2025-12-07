//
//  ExploreView.swift
//  DreamHouse
//
//  Created by Robin on 2025/12/7.
//

import SwiftUI

struct ExploreView: View {
    @Binding var path: NavigationPath
    
    var body: some View {
            VStack{
                Text("This is explore page")
                    .font(.largeTitle)
                    .padding()
                Button("Go to Detail") {
                    path.append(ExploreRoute.exploreDetail)
                }
            }
            .navigationDestination(for: ExploreRoute.self, destination: { route in
                switch route {
                case .exploreDetail:
                    Text("Explore Detail Page")
                        .font(.largeTitle)
                }
            })
            .navigationTitle("Explore")
    }
}
