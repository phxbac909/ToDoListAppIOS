//
//  ToDoListItemViewModel.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

class ToDoListItemViewModel : ObservableObject {
    init(){
        
    }
    func toggleIsDone(item : ToDoItem){
        var _item = item;
        _item.setDone(!item.isDone)
        guard let userId = Auth.auth().currentUser?.uid else {
            print("Error getting user ID")
            return
        }
        Firestore.firestore().collection("users").document(userId).collection("todos").document(_item.id).setData(_item.asDictionary())
    }
}
