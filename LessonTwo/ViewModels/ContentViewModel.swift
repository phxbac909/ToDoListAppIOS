//
//  ContentViewModel.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import Foundation
import FirebaseAuth

class ContentViewModel : ObservableObject {
    
    @Published var userId: String = ""
    var handler : AuthStateDidChangeListenerHandle?
    
    
    public var isSignedIn : Bool  {
        return Auth.auth().currentUser != nil
    }
    
    init(){
        print("lanuch")
        self.handler = Auth.auth().addStateDidChangeListener {
            [weak self] (_, user) in
            DispatchQueue.main.async{
                    self?.userId = user?.uid ?? ""
                print( self?.userId ?? "no id")
                }
            }
    }
    
   
}
