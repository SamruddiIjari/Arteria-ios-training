import Foundation
import SwiftUI
struct TaskRowView: View{
    @Bindable var task: TaskItem
    
    var body:some View{
        HStack(spacing: 12){
            Button{
                task.iscompleted.toggle()
            }
            label:{
                Image(systemName: task.iscompleted ? "checkmark.circle.fill":"circle").font(.title2).foregroundStyle(task.iscompleted ? .green : .secondary).accessibilityLabel(task.iscompleted ? "Mark Incomplete" : "Mark complete")
            }
            .buttonStyle(.plain)
            VStack(alignment: .leading,spacing: 5){
                Text(task.title).font(.headline).strikethrough(task.iscompleted).foregroundStyle(task.iscompleted ? .secondary : .primary)
                
                HStack(spacing:8){
                    Text(task.priority.rawValue)
                    if let dueDate = task.dueDate{
                        Text(dueDate, style: .date)
                    }
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(.vertical,4)
    }
}
