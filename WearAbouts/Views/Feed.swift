//
//  Feed.swift
//  WearAbouts
//
//  Created by Emma Ebeling on 4/2/26.
//

import SwiftUI

struct HomePage: View {
    var body: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: Spacing.medium) {
                ForEach(0..<12, id: \.self) { index in
                    Rectangle()
                        .gridPlaceholder()
                }
            }
            .padding()
        }
    }
}

#Preview {
    HomePage()
}
