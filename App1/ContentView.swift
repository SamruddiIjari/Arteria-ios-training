
import SwiftUI
import SwiftData

struct ContentView: View {

    @Environment(\.modelContext) private var modelContext

    @Query private var items: [Item]

    @State private var itemName = ""

    var body: some View {

        NavigationSplitView {

            VStack {

                TextField("Enter item name", text: $itemName)
                    .textFieldStyle(.roundedBorder)
                    .padding()

                Button(action: addItem) {
                    Label("Add Item", systemImage: "plus")
                }
                .disabled(itemName.trimmingCharacters(in: .whitespaces).isEmpty)

                List {
                    ForEach(items) { item in
                        NavigationLink {
                            VStack {
                                Text(item.name)
                                    .font(.title)

                                Text(item.timestamp, format: .dateTime)
                            }
                        } label: {
                            Text(item.name)
                        }
                    }
                    .onDelete(perform: deleteItems)
                }
            }
            .navigationTitle("My Items")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
            }

        } detail: {
            Text("Select an item")
        }
    }

    private func addItem() {
            let newItem = Item(name: itemName)

            modelContext.insert(newItem)

            itemName = ""
        
    }

    private func deleteItems(offsets: IndexSet) {

            for index in offsets {
                modelContext.delete(items[index])
            }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self)
}

