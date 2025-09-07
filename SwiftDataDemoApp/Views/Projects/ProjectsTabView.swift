//
//  ProjectsTabView.swift
//  SwiftDataDemoApp
//
//  Created by Vladimir on 05.09.2025.
//

import SwiftUI
import SwiftData


// MARK: - ProjectsTabView
struct ProjectsTabView: View {
    
    // MARK: - Private Properties
    
    @Environment(\.modelContext) private var context
    @Query private var projects: [Project]
    
    // MARK: - Private Properties - State
    
    @State private var isProjecting: Bool = false
    @State private var searchText: String = ""
    @State private var sortOrder: SortOrder = .forward
    
    // MARK: - Views
    
    var body: some View {
        NavigationStack {
            ProjectsListView(searchText: searchText,
                             sortOrder: sortOrder)
                .searchable(text: $searchText,
                            placement: .navigationBarDrawer(displayMode: .always),
                            prompt: "Search for Projects")
                .navigationDestination(isPresented: $isProjecting) {
                    ProjectDetailView()
                }
                .navigationTitle("Projects")
                .toolbar {
                    addProjectButton
                    sortOrderSwitch
                }
        }
    }
    
    private var addProjectButton: some View {
        Button("Add Project", systemImage: "plus") {
            isProjecting = true
        }
    }
    
    private var sortOrderSwitch: some View {
        Button(action: toggleSortOrder) {
            switch sortOrder {
            case .forward:
                Image(systemName: "arrow.up")
            case .reverse:
                Image(systemName: "arrow.down")
            }
        }
    }
    
    // MARK: - Private Methods
    
    private func toggleSortOrder() {
        switch sortOrder {
        case .forward:
            sortOrder = .reverse
        case .reverse:
            sortOrder = .forward
        }
    }
    
}


// MARK: - Preview
#Preview {
    ProjectsTabView()
        .modelContainer(for: Employee.self, inMemory: false) { result in
            switch result {
            case .success(let modelContainer):
                try? modelContainer.mainContext.delete(model: Employee.self)
                try? modelContainer.mainContext.delete(model: Project.self)
                fillData(context: modelContainer.mainContext)
            case .failure(let error):
                print(error)
            }
        }
}
