//
//  LoginViewModel.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import Foundation
import FirebaseAuth

class LoginViewModel : ObservableObject {
   
    @Published var email: String = ""
    @Published var password: String = ""
    
    init() {
        
    }
    
    func login(){
        guard !email.trimmingCharacters(in: .whitespaces).isEmpty,
                !password.trimmingCharacters(in: .whitespaces).isEmpty else {
            return
        }
    Auth.auth().signIn(withEmail: email, password : password)
    print("Successfully logged in")
    }
    
    func validate(){
        
    }
}
