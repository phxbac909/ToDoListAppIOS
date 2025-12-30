//
//  User.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import Foundation
struct User : Codable, Identifiable {
    let id : String
    let name : String
    let email : String
    let joindate : TimeInterval
}
