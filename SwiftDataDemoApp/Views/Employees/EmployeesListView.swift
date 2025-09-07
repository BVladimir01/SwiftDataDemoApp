//
//  EmployeesListView.swift
//  SwiftDataDemoApp
//
//  Created by Vladimir on 04.09.2025.
//

import SwiftData
import SwiftUI


// MARK: - EmployeesListView
struct EmployeesListView: View {
    
    // MARK: - Private Properties
    
    @Environment(\.modelContext) private var context
    @Query private var employees: [Employee]
    private var displayedEmployees: [Employee] {employees
        .filter { employee in
            (searchText.isEmpty
             || employee.name.lowercased()
                .contains(searchText.lowercased()))
        }
        .sorted(using: sorting)
    }
    
    private let searchText: String
    private let sorting: KeyPathComparator<Employee>
    
    // MARK: - Views
    
    var body: some View {
        List {
            ForEach(displayedEmployees) { employee in
                NavigationLink {
                    EmployeeDetailView(employee: employee)
                } label: {
                    rowView(for: employee)
                }
            }
            .onDelete { indices in
                deleteEmployees(at: indices)
            }
        }
    }
    
    private func rowView(for employee: Employee) -> some View {
        VStack(alignment: .leading) {
            Text(employee.name)
                .font(.headline)
            Text(employee.team?.rawValue ?? "No team")
                .font(.subheadline)
                .foregroundStyle(employee.team != nil ? .black : .gray)
        }
    }
    
    // MARK: - Private Methods
    
    private func deleteEmployees(at indices: IndexSet) {
        for index in indices {
            context.delete(displayedEmployees[index])
        }
    }
    
    
    // MARK: - Initializer
    
    init(searchText: String, sortParameter: EmployeesSortParameter, sortOrder: SortOrder) {
        self.searchText = searchText
        switch sortParameter {
        case .name:
            sorting  = KeyPathComparator(\.name, order: sortOrder)
        case .team:
            sorting  = KeyPathComparator(\.team, order: sortOrder)
        }
    }
    
}


// MARK: - Preview
#Preview {
    EmployeesListView(searchText: "", sortParameter: .name, sortOrder: .forward)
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
