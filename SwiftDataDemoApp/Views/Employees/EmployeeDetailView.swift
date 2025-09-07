//
//  EmployeeDetailView.swift
//  SwiftDataDemoApp
//
//  Created by Vladimir on 04.09.2025.
//

import SwiftData
import SwiftUI


// MARK: - EmployeeDetailView
struct EmployeeDetailView: View {
    
    // MARK: - Private Properties
    
    private let employee: Employee?
    
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - Private Properties - State
    
    @State private var name: String
    @State private var hasTeam: Bool
    @State private var _team: Team
    private var team: Team? {
        hasTeam ? _team : nil
    }
    
    // MARK: - Views
    
    var body: some View {
        NavigationStack {
            Form {
                generalInfoSection
                if employee != nil {
                    projectsListSection
                }
            }
            .toolbar {
                if employee == nil {
                    saveButton
                } else {
                    addProjectsButton
                }
            }
            .navigationTitle(employee?.name ?? "New Employee")
            .navigationBarTitleDisplayMode(.inline)
            .onDisappear(perform: saveChanges)
        }
    }
    
    @ViewBuilder
    private var generalInfoSection: some View {
        Section("General Info") {
        TextField("Enter Employee's Name", text: $name)
        Toggle("Employee has a Team", isOn: $hasTeam)
            if hasTeam {
                Picker("Employee's Team", selection: $_team) {
                    ForEach(Team.allCases) { team in
                        Text(team.rawValue)
                    }
                }
            }
        }
    }
    
    private var projectsListSection: some View {
        Section("Projects") {
            List {
                ForEach(employee?.projects ?? []) { project in
                    Text(project.title)
                }
                .onDelete { indices in
                    employee?.projects.remove(atOffsets: indices)
                }
            }
        }
    }
    
    private var saveButton: some View {
        Button("Save") {
            guard employee == nil else { return }
            context.insert(Employee(name: name,
                                    team: team,
                                    projects: nil))
            dismiss()
        }
    }
    
    private var addProjectsButton: some View {
        NavigationLink {
            EmployeeManagementView(employee: employee!)
        } label: {
            Image(systemName: "plus")
        }
    }
    
    // MARK: - Private Methods
    
    private func saveChanges() {
        employee?.team = team
        employee?.name = name
    }
    
    // MARK: - Initializer
    
    init(employee: Employee? = nil) {
        guard let employee else {
            self.employee = nil
            self._team = .development
            self.hasTeam = false
            self.name = ""
            return
        }
        self.employee = employee
        self.name = employee.name
        if let team = employee.team {
            hasTeam = true
            self._team = team
        } else {
            hasTeam = false
            self._team = .development
        }
    }
    
}



// MARK: - Preview
#Preview {
    EmployeeDetailView(employee: Employee(name: "Vladimir", team: .development, projects: []))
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
