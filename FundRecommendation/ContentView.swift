//
//  ContentView.swift
//  FundRecommendation
//
//  Created by János Mucsi on 1/1/26.
//

import SwiftUI
import Combine

struct ContentView: View {
    @State private var message = "Hello, world!"
    @State private var counter = 1
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        TabView {
            VStack {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text(message)
                Button("Tap Me") {
                    message = "Clicked"
                }
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.blue)
            .tabItem {
                Image(systemName: "house")
                Text("Home")
            }

            ExploreView(header: "Explore", subheader: "Discover new posts\(counter)")
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Explorexxx")
                }
        }
        .onReceive(timer) { _ in
            counter += 1
        }
    }
}

#Preview {
    ContentView()
}
