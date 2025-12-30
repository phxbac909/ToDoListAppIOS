//
//  RegisterView.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import SwiftUI

struct RegisterView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @StateObject private var viewModel = RegisterViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                // header
                ZStack {
                    RoundedRectangle(cornerRadius: 5)
                        .foregroundColor(.pink)
                    VStack {
                        Text("Create new account")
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
                Form {
                    Section(header: Text("Full name")){
                        TextField("Enter full name", text: $viewModel.fullName)
                    }
                    Section(header: Text("Email")){
                        TextField("Enter your email", text: $viewModel.email).keyboardType(.emailAddress)
                    }
                    Section(header: Text("Password")){
                        SecureField("Repeat password", text: $viewModel.password)
                        }
                    Section(header: Text("Repeat Password")){
                        SecureField("Repeat Password", text: $viewModel.confirmPassword)
                    }
                        Button {
                            if viewModel.register() {dismiss()}
                        } label: {
                            ZStack{
                                RoundedRectangle(cornerRadius: 10)
                                    .foregroundStyle(.pink)
                                Text("Create").foregroundStyle(.white).bold()
                            }
                        }
                }.cornerRadius(30)
                    .frame(height:UIScreen.main.bounds.height-100)
                    .offset(y : 0)
               }
            }
        }
    }


#Preview {
    RegisterView()
}
