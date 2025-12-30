//
//  ProfileView.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import SwiftUI
import FirebaseAuth
import FirebaseFirestore
struct ProfileView: View {
    
    @StateObject var viewModel : ProfileViewModel
    
    
    init(userId: String) {
        self._viewModel = StateObject(wrappedValue: ProfileViewModel(userId: userId))
        
    }
    
    var body: some View {
        NavigationView{
            VStack{
                VStack{
                    Image("avatar")
                        .resizable()
                        .frame(width: 160, height: 160)
                        .padding()
                        .overlay(Circle().stroke(Color.gray, lineWidth: 1))
                    Spacer()
                    HStack{
                        Text("User Name : ").font(.headline)
                        Text(viewModel.user?.name ?? " ... ").font(.headline).bold()
                    }.padding()
                    HStack{
                        Text("Email : ").font(.headline)
                        Text(viewModel.user?.email ?? " ... ").font(.headline).bold()
                    }.padding()
                    HStack{
                        Text("Joined Date : ").font(.headline)
                        Text(Date(timeIntervalSince1970: viewModel.user?.joindate ?? 0).formatted(date: .abbreviated, time: .shortened)).font(.headline).bold()
                    }.padding()
                    Spacer()
                    Button {
                        viewModel.logout();
                    } label: {
                        ZStack{
                            RoundedRectangle(cornerRadius: 15)
                                .foregroundColor(.green).padding(.horizontal,-20)
                                .frame(width: 150, height: 50)
                            HStack{
                                Image(systemName: "arrowshape.left").foregroundStyle(.white)
                                Text("Log acout").foregroundStyle(.white).bold()
                            }
                        }
                    }
                    Spacer()
                }
              
            }.navigationTitle("Profile")
        }
    }
}

#Preview {
    ProfileView(userId: "hXXJv0nBsdMXFOoR5ZlFzmknHfB3")
}
