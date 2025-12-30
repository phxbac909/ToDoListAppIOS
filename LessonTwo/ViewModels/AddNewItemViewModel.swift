//
//  AddNewItemViewModel.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore
class AddNewItemViewModel:ObservableObject {
        
    @Published var title : String = ""
    @Published var content : String = ""
    @Published var isCompleted : Bool = false
    @Published var date : Date = Date()
    @Published var showAlert = false
    
    init(){
       
    }
    
    func save(){
        
        guard let userId = Auth.auth().currentUser?.uid else {
            print("User Id not found !")
            return
        }
        let idItem = UUID().uuidString
        let newItem = ToDoItem(id: idItem, title: title, isDone: isCompleted, content: content, date: Date().timeIntervalSince1970)
        
        Firestore.firestore().collection("users").document(userId).collection("todos").document(idItem).setData(newItem.asDictionary())
    }
    
    var validate : Bool  {
        guard !title.isEmpty,
              date >= Date().addingTimeInterval(-86400)
        else {
            return false
        }
        return true
    }
    
}
