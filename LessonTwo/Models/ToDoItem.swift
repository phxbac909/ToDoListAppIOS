//
//  ToDoListItem.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import Foundation
struct ToDoListItem: Identifiable,Codable {
    let id: String
    let title: String
    var isDone: Bool
    let content : String
    let date : Date
    
    mutating func setDone(_ done: Bool) {
        self.isDone = done
    }
}
