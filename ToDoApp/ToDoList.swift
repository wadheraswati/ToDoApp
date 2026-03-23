//
//  ContentView.swift
//  ToDoApp
//
//  Created by Swati Seera on 2026-03-23.
//

import SwiftUI

struct ToDoList: View {
    
    @ObservedObject var viewModel = ToDoViewModel()
    @State private var text: String = "Add your title here"
    
    var body: some View {
        NavigationStack {
            List {
                ForEach($viewModel.tasks, id: \.id) { $task in
                    ToDoRow(task: $task)
                }
                .onDelete(perform: viewModel.deleteTasks)
            }
            .toolbar(content: {
                Button("+") {
                    viewModel.add(task: Task(id: UUID(), title: text, isCompleted: false))
                }
            })
        }
    }
}

struct ToDoRow: View {
    @Binding var task: Task
    @FocusState private var isInputActive: Bool

    var body: some View {
        HStack {
            TextField("Add your title here", text: $task.title)
                .font(.body)
                .padding()
                .border(Color.gray, width: 1) // Add a border for visibility
                .frame(minHeight: 50)
                .focused($isInputActive)
            Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                .resizable()
                .frame(width: 24, height: 24)
                .onTapGesture {
                    task.isCompleted.toggle()
                }
        }
    }
}

#Preview {
    ToDoList()
}
