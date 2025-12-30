//
//  ContentView.swift
//  LessonTwo
//
//  Created by TTC on 25/2/25.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject var viewModel = ContentViewModel()
    
    var body: some View {
        if viewModel.isSignedIn && !viewModel.userId.isEmpty {
            TabView {
                ToDoListView(userId: viewModel.userId)
                    .tabItem{
                        Label("ToDo List", systemImage: "house")
                }
                ProfileView(userId: viewModel.userId)
                    .tabItem{
                        Label("Profile", systemImage: "person.circle")
                    }
                
            }
        }
        else {
            LoginView()
        }
    }
}

#Preview {
    ContentView()
}
