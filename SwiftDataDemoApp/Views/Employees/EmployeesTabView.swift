//
//  EmployeesView.swift
//  SwiftDataDemoApp
//
//  Created by Vladimir on 04.09.2025.
//

import SwiftUI
import SwiftData


// MARK: - EmployeesTabView
struct EmployeesTabView: View {
    
    // MARK: - Private Properties
    
    @Environment(\.modelContext) private var context
    @Query private var employees: [Employee]
    
    // MARK: - Private Properties - State
    
    @State private var isHiring: Bool = false
    @State private var searchText: String = ""
    @State private var sortOrder: SortOrder = .forward
    @State private var sortParameter: EmployeesSortParameter = .name
    
    // MARK: - Views
    
    var body: some View {
        NavigationStack {
            EmployeesListView(searchText: searchText,
                              sortParameter: sortParameter,
                              sortOrder: sortOrder)
                .searchable(text: $searchText,
                            placement: .navigationBarDrawer(displayMode: .always),
                            prompt: "Search for Employees")
                .navigationDestination(isPresented: $isHiring) {
                    EmployeeDetailView()
                }
                .navigationTitle("Employees")
                .toolbar {
                    addEmployeeButton
                    sortMenu
                }
        }
    }
    
    private var addEmployeeButton: some View {
        Button("Add Employee", systemImage: "plus") {
            isHiring = true
        }
    }
    
    private var sortMenu: some View {
        Menu("Sorting", systemImage: "arrow.up.arrow.down") {
            Section("Sort by") {
                ForEach(EmployeesSortParameter.allCases) { parameter in
                    Button {
                        selectSortParameter(parameter)
                    } label: {
                        labelForMenu(with: parameter)
                    }
                }
            }
        }
    }
    
    private func labelForMenu(with parameter: EmployeesSortParameter) -> some View {
        HStack {
            Text(parameter.rawValue.capitalized)
            if parameter == sortParameter {
                switch sortOrder {
                case .forward:
                    Image(systemName: "arrow.down")
                case .reverse:
                    Image(systemName: "arrow.up")
                }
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
    
    private func selectSortParameter(_ parameter: EmployeesSortParameter) {
        if sortParameter == parameter {
            toggleSortOrder()
        }
        else {
            sortOrder = .forward
            sortParameter = parameter
        }
    }
    
}


// MARK: - EmployeesSortParameter
enum EmployeesSortParameter: String, CaseIterable, Equatable, Identifiable {
    case name, team
    var id: Self { self }
}


// MARK: - Preview
#Preview {
    EmployeesTabView()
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
