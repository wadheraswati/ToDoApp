//
//  ToDoViewModel.swift
//  ToDoApp
//
//  Created by Swati Seera on 2026-03-23.
//

import Combine
import SwiftUI

class ToDoViewModel: ObservableObject {
    @Published var tasks: [Task] = []
    
    func add(task: Task) {
        tasks.append(task)
    }
    
    func remove(task: Task) {
        if let index = tasks.firstIndex(where: {$0.id == task.id}) {
            tasks.remove(at: index)
        }
    }
    
    func deleteTasks(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets) // Update the state property
    }
    
    func updateStatus(isCompleted: Bool, task: Task) {
        if let index = tasks.firstIndex(where: {$0.id == task.id}) {
            tasks[index].isCompleted = isCompleted
        }
    }
    
    func updateTitle(task: Task, title: String) {
        if let index = tasks.firstIndex(where: {$0.id == task.id}) {
            tasks[index].title = title
        }
    }
}
