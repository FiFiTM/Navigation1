//
//  ContentView.swift
//  Navigation1
//
//  Created by Bartosz Pabian on 16/08/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            WelcomeView()
                .navigationDestination(for: String.self) { destination in DetailView()}
        }
    }
}

struct WelcomeView: View {
    var body: some View {
        VStack {
            Text("Welcome")
            NavigationLink("Next", value: "Next")
                .buttonStyle(.borderedProminent)
        }
    }
}

struct DetailView: View {
    var body: some View {
        Text("Hello, SwiftUI Navigation!")
    }
}

#Preview {
    ContentView()
}
