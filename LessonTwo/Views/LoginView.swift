//
//  LoginView.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject private var viewModel = LoginViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                // header
                ZStack {
                    RoundedRectangle(cornerRadius: 5)
                        .foregroundColor(.green)
                    VStack {
                        Text("Welcome to ToDoAppBeta")
                            .font(.title)
                            .foregroundStyle(.white)
                            .bold()
                        Text("Design by TTC")
                            .font(.subheadline)
                            .fontWeight(.light)
                            .foregroundStyle(.white)
                    }
                }.frame(width: UIScreen.main.bounds.width*3,height: 350).offset(y:100)
                //login form
                ZStack {
                    Form {
                        Section(header: Text("Email")){
                            TextField("Enter your email or user name", text: $viewModel.email).keyboardType(.emailAddress)
                        }
                        Section(header: Text("Password")){
                            SecureField("Enter your Password" , text: $viewModel.password)
                        }
                        Button {
                            viewModel.login()
                        } label: {
                            ZStack{
                                RoundedRectangle(cornerRadius: 5)
                                    .foregroundColor(.green).padding(.horizontal,-20)
                                Text("Login").foregroundStyle(.white).bold()
                            }
                        }
                    }.cornerRadius(30)
                    Spacer()
                    //register
                    VStack{
                        Text("New user ?")
                        NavigationLink("Create new account",destination: RegisterView())
                    }
                }.frame(height:UIScreen.main.bounds.height-100).offset(y:70)
            }
        }
    }
}

#Preview {
    LoginView()
}
