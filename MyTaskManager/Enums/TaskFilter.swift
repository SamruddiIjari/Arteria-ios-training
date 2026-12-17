enum TaskFilter: String , CaseIterable , Identifiable{
    case all="ALL"
    case active="Active"
    case completed="Completed"
    var id: String{
        rawValue
    }
}
