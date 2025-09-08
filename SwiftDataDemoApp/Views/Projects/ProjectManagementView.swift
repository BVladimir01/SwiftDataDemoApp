//
//  ProjectManagementView.swift
//  SwiftDataDemoApp
//
//  Created by Vladimir on 07.09.2025.
//

import SwiftUI
import SwiftData


// MARK: - ProjectManagementView
struct ProjectManagementView: View {
    
    // MARK: - Private Properties
    
    private let project: Project
    
    @Query private var employees: [Employee]
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - Private Properties - State
    
    @State private var selectedEmployees: Set<Employee> = []
    
    // MARK: - Views
    
    var body: some View {
        NavigationStack {
            List(employees,
                 selection: $selectedEmployees) { employee in
                rowView(for: employee)
            }
            .navigationTitle("Assign employees to project")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                saveButton
            }
        }
    }
    
    private func rowView(for employee: Employee) -> some View {
        HStack {
            Text(employee.name)
            Spacer()
            Toggle(isOn: Binding(get: {
                return selectedEmployees.contains(employee)
            }, set: { isIncluded in
                if isIncluded {
                    selectedEmployees.insert(employee)
                } else {
                    selectedEmployees.remove(employee)
                }
            }), label: {EmptyView()})
        }
    }
    
    private var saveButton: some View {
        Button("Save") {
            for employee in selectedEmployees {
                project.assignees.append(employee)
            }
            try? context.save()
            dismiss()
        }
    }
    
    // MARK: - Initializer
    
    init(project: Project) {
        self.project = project
        let assignedEmployeesIDs = project.assignees.map { $0.id }
        let filter = #Predicate<Employee> { employee in
            !assignedEmployeesIDs.contains(employee.id)
        }
        _employees = Query(filter: filter)
    }
    
}


// MARK: - Preview
#Preview {
    ProjectManagementView(project: Project(title: "Some Project",
                                           deadline: .now + 10000,
                                           assignees: []))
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
