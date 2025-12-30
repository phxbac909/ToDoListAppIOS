//
//  AddNewItemView.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import SwiftUI

struct AddNewItemView: View {
    
    @StateObject var viewModel = AddNewItemViewModel()
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            Form {
                Section(header : Text("Add new To-Do item").font(.system(size: 18, weight: .bold))){
                }
                TextField("Titile", text: $viewModel.title)
                TextField("Content", text: $viewModel.content)
                DatePicker("Due Date ", selection: $viewModel.date)
                    .datePickerStyle(GraphicalDatePickerStyle())
                ZStack{
                    RoundedRectangle(cornerRadius: 5)
                        .foregroundColor(.green).padding(.horizontal,-20)
                    HStack{
                        Button {
                            if viewModel.validate  {
                                viewModel.save()
                                dismiss()
                            }
                            else {
                                viewModel.showAlert = true
                            }
                           
                        } label: {
                            Text("Save").foregroundStyle(.white)
                        }
                        Image(systemName: "square.and.pencil").foregroundStyle(.white)
                    }
                }.padding(20)
            }.alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text("Info "), message: Text("Please fill all the fields"), dismissButton: .default(Text("OK")))
            }
        }
    }
}

#Preview {
    AddNewItemView()
}
