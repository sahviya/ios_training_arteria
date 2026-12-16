//  pr05
//
//  Created by Sahviya on 16/12/26.
//
import SwiftUI
import SwiftData

enum TaskFilter: String, CaseIterable, Identifiable {

    case all = "All"
    case active = "Active"
    case completed = "Completed"

    var id: String {
        rawValue
    }
}

struct ContentView: View {

    @Environment(\.modelContext) private var modelContext

    @Query(sort: \TaskItem.createdAt, order: .reverse)
    private var tasks: [TaskItem]

    @State private var searchText = ""
    @State private var selectedFilter: TaskFilter = .all
    @State private var showingAddTask = false

    private var visibleTasks: [TaskItem] {

        tasks.filter { task in

            let matchesSearch = searchText.isEmpty ||
                task.title.localizedCaseInsensitiveContains(searchText) ||
                task.notes.localizedCaseInsensitiveContains(searchText)

            let matchesFilter: Bool

            switch selectedFilter {

            case .all:
                matchesFilter = true

            case .active:
                matchesFilter = !task.isCompleted

            case .completed:
                matchesFilter = task.isCompleted
            }

            return matchesSearch && matchesFilter
        }
    }

    var body: some View {

        NavigationStack {

            VStack {

                Picker("Filter", selection: $selectedFilter) {

                    ForEach(TaskFilter.allCases) { filter in
                        Text(filter.rawValue).tag(filter)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                if visibleTasks.isEmpty {

                    ContentUnavailableView(
                        "No Tasks",
                        systemImage: "checklist",
                        description: Text("Add a task or change your filters.")
                    )

                } else {

                    List {

                        ForEach(visibleTasks) { task in

                            NavigationLink {
                                TaskDetailView(task: task)
                            } label: {
                                TaskRowView(task: task)
                            }
                        }
                        .onDelete(perform: deleteTasks)
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("My Tasks")
            .searchable(
                text: $searchText,
                prompt: "Search title or notes"
            )
            .toolbar {

                ToolbarItem(placement: .topBarTrailing) {

                    Button {
                        showingAddTask = true
                    } label: {
                        Label("Add Task", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddTask) {
                AddTaskView()
            }
        }
    }

    private func deleteTasks(at offsets: IndexSet) {

        for index in offsets {
            modelContext.delete(visibleTasks[index])
        }
    }
}
