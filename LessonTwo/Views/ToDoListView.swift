//
//  ToDoListView.swift
//  LessonTwo
//
//  Created by TTC on 26/2/25.
//

import SwiftUI
import FirebaseFirestore

struct ToDoListView: View {
    
    @StateObject var viewModel : ToDoListViewModel
    @FirestoreQuery var items : [ToDoItem]
    var userId : String
    
    init(userId : String) {
        self._items = FirestoreQuery(collectionPath: "users/\(userId)/todos")
        self.userId = userId
        self._viewModel = StateObject(wrappedValue: ToDoListViewModel())
    }
    
    var body: some View {
        NavigationView {
            VStack{
                List(self.items) {
                    item in ToDoListItemView(item: item)
                        .swipeActions{
                        Button  {
                            viewModel.deleteItem(item: item, userId : self.userId)
                        } label: {
                            Text("Delete").foregroundStyle(.red)
                        }
                    }.tint(.red)
                }.listStyle(PlainListStyle())
            }.navigationTitle("To-Do List")
                .toolbar {
                    Button {
                        viewModel.isShowingAddNewItemView = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
                .sheet(isPresented: $viewModel.isShowingAddNewItemView) {
                    AddNewItemView()
                }
        }
    }
}

#Preview {
    ToDoListView(userId : "hXXJv0nBsdMXFOoR5ZlFzmknHfB3")
}
