//
//  ToDoListItemView.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import SwiftUI
import FirebaseFirestore
struct ToDoListItemView: View {
    
    @StateObject var viewModel = ToDoListItemViewModel()
    let item : ToDoItem
    
    var body: some View {
        HStack{
            VStack(alignment: .listRowSeparatorLeading){
                HStack{
                    Text(item.title).bold()
                    Text("( \(item.content) ) ").font(.subheadline).foregroundStyle(.gray).italic()
                }
                Text(Date(timeIntervalSince1970: item.date).formatted(date: .abbreviated, time: .shortened)).font(.footnote).foregroundStyle(.secondary)
            }
            Spacer()
            Button {
                viewModel.toggleIsDone(item : item)
            } label : {
                Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
            }
        }.padding(.horizontal,20)
    }
}

#Preview {
    ToDoListItemView(item : ToDoItem(id: "NaN", title: "This is a test", isDone: true, content: "No", date: Date().timeIntervalSince1970))
}
