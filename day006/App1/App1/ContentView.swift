//
//  ContentView.swift
//  App1
//
//  Created by Rocky Gorai on 17/12/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]

    var body: some View {
        NavigationSplitView {
            List {
                ForEach(Array(items.enumerated()),id: \.element.id ){index, item in
                    NavigationLink {
                        VStack{
                            Text("Hello User!!").font(.largeTitle)
                            Text("Welcome to my Project").font(.title2)
                            Text("Task \(index+1) details: ")
                            //Text("Task details")
                            
                            
                            Text("Item at \(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))")
                            
                        } }
                    label:
                    {
                        Text("Task \(index+1) ---> ")
                        Text("\(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))")
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
                ToolbarItem {
                    Button(action: addItem) {
                        Label("Add Item", systemImage: "plus")
                    }
                }
            }
        } detail: {
            VStack{
                Text("Hello User").font(.largeTitle)
                Text("Welcome to my Project").font(.title2)
            }
        }
    }

    private func addItem() {
        withAnimation {
            let newItem = Item(timestamp: Date())
            modelContext.insert(newItem)
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
