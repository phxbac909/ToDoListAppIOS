//
//  ToDoListViewModel.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import Foundation
import FirebaseFirestore
class ToDoListViewModel : ObservableObject {
    
    @Published var isShowingAddNewItemView: Bool = false
    
    
    init(){
        
    }
    
    func deleteItem(item : ToDoItem, userId: String)   {
        print("\(userId) -- \(item.id)")
//        do {
//            try
        Firestore.firestore().collection("users").document(userId).collection("todos").document(item.id).delete(){
            err in print(err?.localizedDescription ?? "")
        }
//        }
//        catch {
//            print("Error removing item : \(error.localizedDescription)")
//        }
    }
    
   
    
}
