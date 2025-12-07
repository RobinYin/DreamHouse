//
//  ProfileView.swift
//  DreamHouse
//
//  Created by Robin on 2025/12/7.
//

import SwiftUI

struct ProfileView: View {
    @Binding var path: NavigationPath
    
    var body: some View {
            VStack {
                Text("This is profile page")
                    .font(.largeTitle)
                    .padding()
                Button("Go to Detail") {
                    path.append(ProfileRoute.profileDetail)
                }
            }
            .navigationDestination(for: ProfileRoute.self, destination: { route in
                switch route {
                case .profileDetail:
                    Text("Profile Detail page")
                        .font(.largeTitle)
                }
            })
            .navigationTitle("Profile")
    }
}
