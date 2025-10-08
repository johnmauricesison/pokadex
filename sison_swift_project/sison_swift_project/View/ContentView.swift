// Views/Root/ContentView.swift
import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("Home", systemImage: "house") }

            DeckListView()
                .tabItem { Label("Decks", systemImage: "square.stack.3d.up") }

            KanbanView()
                .tabItem { Label("Kanban", systemImage: "rectangle.3.offgrid") }

            PomodoroView()
                .tabItem { Label("Pomodoro", systemImage: "timer") }

            ProfileView()
                .tabItem { Label("Profile", systemImage: "person.crop.circle") }
        }
        .tint(.primary)
        .background(GlassBackground())
    }
}

#Preview { ContentView() }
