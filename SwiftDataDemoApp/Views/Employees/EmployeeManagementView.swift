//
//  EmployeeManagementView.swift
//  SwiftDataDemoApp
//
//  Created by Vladimir on 07.09.2025.
//

import SwiftUI
import SwiftData


// MARK: - EmployeeManagementView
struct EmployeeManagementView: View {
    
    // MARK: - Private Properties
    
    private let employee: Employee
    
    @Query private var projects: [Project]
    private var displayedProjects : [Project] {
        projects.filter { project in
            !project.assignees.contains(employee)
        }
    }

    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - Private Properties - State
    
    @State private var selectedProjects: Set<Project> = []
    
    // MARK: - Views
    
    var body: some View {
        NavigationStack {
            List(displayedProjects,
                 selection: $selectedProjects) { project in
                rowView(for: project)
            }
            .navigationTitle("Assign projects to employee")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                saveButton
            }
        }
    }
    
    private func rowView(for project: Project) -> some View {
        HStack {
            Text(project.title)
            Spacer()
            Toggle(isOn: Binding(get: {
                return selectedProjects.contains(project)
            }, set: { isIncluded in
                if isIncluded {
                    selectedProjects.insert(project)
                } else {
                    selectedProjects.remove(project)
                }
            }), label: {EmptyView()})
        }
    }
    
    private var saveButton: some View {
        Button("Save") {
            for project in selectedProjects {
                project.assignees.append(employee)
            }
            try? context.save()
            dismiss()
        }
    }
    
    // MARK: - Initializer
    
    init(employee: Employee) {
        self.employee = employee
    }
    
}


// MARK: - Preview
#Preview {
    EmployeeManagementView(employee: Employee(name: "Vladimir", team: .development, projects: []))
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
