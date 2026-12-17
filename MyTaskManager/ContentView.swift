import Foundation
import SwiftUI
import SwiftData

struct ContentView: View{
    @Environment(\.modelContext)
    private var modelContext
    @Query(sort:\TaskItem.createdAt, order: .reverse)
    private var tasks:[TaskItem]
    
    @State private var searchText=""
    @State private var selectedFilter:TaskFilter = .all
    @State private var showingAddTask=false
    
    private var visibleTasks:[TaskItem]{
        tasks.filter{
            task in
            let matchesSearch=searchText.isEmpty ||
            task.title.localizedCaseInsensitiveContains(searchText)||task.notes.localizedCaseInsensitiveContains(searchText)
            
            let matchesFilter: Bool
            switch selectedFilter{
            case .all: matchesFilter = true
            case.active: matchesFilter = !task.iscompleted
            case.completed: matchesFilter = task.iscompleted
            }
            return matchesSearch && matchesFilter
        }
        
    }
    var body: some View{
        NavigationStack{
            VStack{
                Picker("Filter", selection: $selectedFilter){
                    ForEach(TaskFilter.allCases){
                        filter in Text(filter.rawValue).tag(filter)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                
                if visibleTasks.isEmpty{
                    ContentUnavailableView("No Tasks", systemImage: "checklist",
                                           description: Text("Add a task or change your filters"))}
                                           else{
                        List{
                            ForEach(visibleTasks){
                                task in
                                NavigationLink{
                                    TaskDetail(task: task)
                                }label:{
                                    TaskRowView(task: task)
                                }
                            }
                            .onDelete(perform: deleteTasks)
                        }
                        .listStyle(.insetGrouped)
                    }
                                           }
                    .navigationTitle("My Tasks")
                    .searchable(text: $searchText, prompt: "Search titlte or notes")
                    .toolbar{
                        ToolbarItem(placement: .topBarTrailing){
                            Button{
                                showingAddTask=true
                            }label: {
                                Label("Add Task",systemImage: "plus")
                            }
                        }
                    }
                    .sheet(isPresented: $showingAddTask){
                        AddTaskView()
                    }
            }
        }
        private func deleteTasks(at offsets: IndexSet){
            for index in offsets{
                modelContext.delete(visibleTasks[index])
            }
        }
    }
