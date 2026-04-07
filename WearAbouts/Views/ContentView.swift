//
//  ContentView.swift
//  WearAbouts
//
//  Created by Emma Ebeling on 4/2/26.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedPage: Int = 1
    
    var body: some View {
        VStack(spacing: 0) {
            // NAV BAR
            HStack {
                Text("WearAbouts")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Spacer()
                
                Button(action: { selectedPage = 1 }) {
                    Image(systemName: "house.fill")
                }
                .navButton(isSelected: selectedPage == 1)
                
                Button(action: { selectedPage = 2 }) {
                    Image(systemName: "map.fill")
                }
                .navButton(isSelected: selectedPage == 2)
                
                Button(action: { selectedPage = 3 }) {
                    Image(systemName: "person.fill")
                }
                .navButton(isSelected: selectedPage == 3)
            }
            .padding()
            .background(Color.appBackground)
            
            Divider()
            
            // PAGE CONTENT
            if selectedPage == 1 {
                HomePage()
            } else if selectedPage == 2 {
                MapPage()
            } else {
                ProfilePage()
            }
        }
    }
}

#Preview {
    ContentView()
}
