//
//  Extensions.swift
//  LessonTwo
//
//  Created by TTC on 27/2/25.
//

import Foundation

extension Encodable {
    func asDictionary()  -> [String: Any] {
        guard let data = try? JSONEncoder().encode(self) else {return [:]}
        guard let json = try? JSONSerialization.jsonObject(with: data, options: []) else {return [:]}
        guard let dictionary = json as? [String: Any] else {
            return [:]
        }
        return dictionary
    }
}
