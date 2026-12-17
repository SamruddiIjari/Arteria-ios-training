import Foundation
import SwiftData
import SwiftUI

struct AddTaskView: View{
    @Environment(\.modelContext)
    private var modelContext
    @Environment(\.dismiss)
    private var dismiss
    
    @State private var title=""
    @State private var notes=""
    @State private var priority:TaskPriority = .medium
    @State private var includeDueDate=false
    @State private var dueDate=Date.now
    @State private var errorMessage: String?
    
    
    private var  cleanTitle: String{
        title.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    var body: some View{
        NavigationStack{
            Form{
                Section("Task"){
                    TextField("Title", text: $title)
                    TextField("Nites", text: $notes, axis: .vertical).lineLimit(3...6)
                }
                Section("Details"){
                    Picker("Priority", selection: $priority){
                        ForEach(TaskPriority.allCases){
                            item in Text(item.rawValue).tag(item)
                        }
                    }
                    Toggle("Set due date", isOn: $includeDueDate)
                    if includeDueDate{
                        DatePicker("Due Date", selection: $dueDate, displayedComponents: .date)
                    }
                }
                if let errorMessage{
                    Section{
                        Text(errorMessage).foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .cancellationAction){
                    Button("Cancel"){dismiss()}
                }
                ToolbarItem(placement: .confirmationAction){
                    Button("Save", action: saveTask)
                        .disabled(cleanTitle.isEmpty)
                }
            }
        }
    }
    private func saveTask(){
        guard !cleanTitle.isEmpty else{
            errorMessage="Please enter a task title."
            return
        }
        let task=TaskItem(
            title: cleanTitle,
            notes: notes.trimmingCharacters(in: .whitespacesAndNewlines),
            dueDate: includeDueDate ? dueDate : nil,
            priority: priority
        )
        modelContext.insert(task)
        dismiss()
    }
}

