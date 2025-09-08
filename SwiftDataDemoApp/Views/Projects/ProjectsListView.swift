//
//  ProjectsListView.swift
//  SwiftDataDemoApp
//
//  Created by Vladimir on 05.09.2025.
//

import SwiftUI
import SwiftData


// MARK: - ProjectsListView
struct ProjectsListView: View {
    
    // MARK: - Private Properties
    
    @Query private var projects: [Project]
    @Environment(\.modelContext) private var context
    
    // MARK: - Views
    
    var body: some View {
        List {
            ForEach(projects) { project in
                NavigationLink {
                    ProjectDetailView(project: project)
                } label: {
                    rowView(for: project)
                }
            }
            .onDelete { indices in
                deleteProjects(at: indices)
            }
        }
    }
    
    private func rowView(for project: Project) -> some View{
        HStack {
            VStack(alignment: .leading) {
                Text(project.title)
                    .font(.headline)
                HStack {
                    ForEach(project.assignees) { employee in
                        Text(employee.name)
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                    }
                }
            }
            Spacer()
            if project.deadline != nil {
                Text(project.deadline?.formatted(date: .abbreviated, time: .omitted) ?? "")
            }
        }
    }
    
    // MARK: - Private Methods
    
    private func deleteProjects(at indices: IndexSet) {
        for index in indices {
            context.delete(projects[index])
        }
    }
    // MARK: - Initializer
    
    init(searchText: String, sortOrder: SortOrder) {
        let projectsFilter = #Predicate<Project> { project in
            return (searchText.isEmpty
                    || project.title.localizedStandardContains(searchText))
        }
        let sortDescriptor = SortDescriptor<Project>(\.title,
                                                      order: sortOrder)
        _projects = Query(filter: projectsFilter,
                          sort: [sortDescriptor])
    }
    
}


// MARK: - Preview
#Preview {
    ProjectsListView(searchText: "", sortOrder: .forward)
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
