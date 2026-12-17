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

    @State private var showAddTaskSheet = false
    @State private var newTaskName = ""
    @State private var searchText = ""

    // Filter tasks based on search text
    private var filteredItems: [Item] {
        items.filter { item in
            searchText.isEmpty ||
            (item.taskName?.localizedCaseInsensitiveContains(searchText) ?? false)
        }
    }

    var body: some View {

        NavigationSplitView {

            List {
                Section {
                    ForEach(filteredItems) { item in

                        NavigationLink {
                            VStack(spacing: 15) {
                                Text(item.taskName ?? "Untitled Task")
                                    .font(.largeTitle)
                                    .foregroundStyle(.white)

                                Text("Created at: \(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))")
                                    .font(.title2)
                                    .foregroundStyle(.gray)
                            }
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(Color(red: 0.14, green: 0.14, blue: 0.16))

                        } label: {
                            HStack(spacing: 12) {

                                Image(systemName: "circle")
                                    .foregroundStyle(.purple)

                                Text(item.taskName ?? "Untitled Task")
                                    .font(.headline)
                                    .foregroundStyle(.white)

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                            }
                            .padding()
                            .background(Color(red: 0.20, green: 0.20, blue: 0.23))
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                    }
                    .onDelete { offsets in
                        deleteItems(offsets: offsets, from: filteredItems)
                    }

                } header: {
                    Text("MY TASKS")
                        .font(.headline)
                        .foregroundStyle(.purple)
                }
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .background(Color(red: 0.14, green: 0.14, blue: 0.16))
            .searchable(text: $searchText, prompt: "Search tasks")
            .toolbar {

                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: addItem) {
                        Image(systemName: "plus")
                            .foregroundStyle(.purple)
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                        .foregroundStyle(.purple)
                }
            }

        } detail: {

            VStack(spacing: 12) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 55))
                    .foregroundStyle(.purple)

                Text("Hello User")
                    .font(.largeTitle)
                    .foregroundStyle(.white)

                Text("Welcome to my Project")
                    .font(.title2)
                    .foregroundStyle(.gray)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(red: 0.14, green: 0.14, blue: 0.16))
        }

        // Add Task Screen
        .sheet(isPresented: $showAddTaskSheet) {

            NavigationStack {
                Form {
                    TextField("Enter task name", text: $newTaskName)
                }
                .navigationTitle("New Task")
                .toolbar {

                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            showAddTaskSheet = false
                        }
                    }

                    ToolbarItem(placement: .confirmationAction) {
                        Button("Save", action: saveTask)
                            .disabled(newTaskName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    }
                }
            }
        }
    }

    // Open Add Task Screen
    private func addItem() {
        newTaskName = ""
        showAddTaskSheet = true
    }

    // Save User Entered Task
    private func saveTask() {
        let trimmedName = newTaskName.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedName.isEmpty else {
            return
        }

        withAnimation {
            let newItem = Item(taskName: trimmedName)
            modelContext.insert(newItem)
        }

        showAddTaskSheet = false
    }

    // Delete Tasks
    private func deleteItems(offsets: IndexSet, from displayedItems: [Item]) {
        withAnimation {
            for index in offsets {
                modelContext.delete(displayedItems[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
