//
//  RegisterViewModel.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

class RegisterViewModel : ObservableObject {
    
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var confirmPassword: String = ""
    @Published var fullName : String = ""
    
    init () {
        
    }
    
    func register() -> Bool {
        guard validate() else {
            return false
        }
        Auth.auth().createUser(withEmail: email, password: password) {[weak self] result, error in
            guard let userId = result?.user.uid else {
                print(error?.localizedDescription ?? "")
                print("Create id fail !")
                return
            }
            self?.insertNewUser(id: userId)
        }
        print("Register succes !")
        return true
    }
    
    func insertNewUser(id:String) {
        Firestore.firestore().collection("users").document(id).setData(User(id : id, name : fullName , email : email, joindate : Date().timeIntervalSince1970).asDictionary())
        print("Inserted")
    }
    
    func validate() -> Bool {
        guard !email.trimmingCharacters(in: .whitespaces).isEmpty,
              !password.trimmingCharacters(in: .whitespaces).isEmpty
//              !(confirmPassword==password)
        else {
            print("validate fail !")
            return false
        }
        print("validate success !")
        return true
    }
}
