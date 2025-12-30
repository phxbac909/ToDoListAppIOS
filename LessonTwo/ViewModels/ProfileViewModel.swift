//
//  ProfileViewModel.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import Foundation
import FirebaseFirestore
import FirebaseAuth
class ProfileViewModel : ObservableObject  {
    
    @Published var userId : String
    @Published var user : User?
    
    init(userId: String) {
        self.userId = userId
        Firestore.firestore().collection("users").document(userId).getDocument { (snapshot, error) in
            if let error = error {
                print("Error getting document: \(error)")
            } else if snapshot != nil {
                self.user = try? snapshot?.data(as: User.self)
            }
        }
    }
    func logout(){
        do {
            try Auth.auth().signOut()
        } catch {
            print(error.localizedDescription)
        }
    }
    
}
