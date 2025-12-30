//
//  LessonTwoApp.swift
//  LessonTwo
//
//  Created by TTC on 25/2/25.
//

import SwiftUI
import FirebaseCore

@main
struct LessonTwoApp: App {
    
    init(){
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
