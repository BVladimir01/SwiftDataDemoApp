//
//  ProjectDetailView.swift
//  SwiftDataDemoApp
//
//  Created by Vladimir on 05.09.2025.
//

import SwiftUI
import SwiftData


// MARK: - ProjectDetailView
struct ProjectDetailView: View {
    
    // MARK: - Private Properties
    
    private let project: Project?
    
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - Private Properties - State
    
    @State private var title: String
    @State private var hasDueDate: Bool
    @State private var _deadline: Date
    private var deadline: Date? {
        hasDueDate ? _deadline : nil
    }
    
    // MARK: - Views
    
    var body: some View {
        NavigationStack {
            Form {
                generalInfoSection
                if project != nil {
                    assigneesListSection
                }
            }
            .toolbar {
                if project == nil {
                    saveButton
                } else {
                    addAssigneesButton
                }
            }
            .navigationTitle(project?.title ?? "New Project")
            .navigationBarTitleDisplayMode(.inline)
            .onDisappear(perform: saveChanges)
        }
    }
    
    @ViewBuilder
    private var generalInfoSection: some View {
        Section("General Info") {
            TextField("Enter Project Title", text: $title)
            Toggle("Project has Deadline", isOn: $hasDueDate)
            if hasDueDate {
                DatePicker("Project's due Date",
                           selection: $_deadline,
                           displayedComponents: [.date])
            }
        }
    }
    
    private var assigneesListSection: some View {
        Section("Assignees") {
            List {
                ForEach(project?.assignees ?? []) { employee in
                    Text(employee.name)
                }
                .onDelete { indices in
                    project?.assignees.remove(atOffsets: indices)
                }
            }
        }
    }
    
    private var addAssigneesButton: some View {
        NavigationLink {
            ProjectManagementView(project: project!)
        } label: {
            Image(systemName: "plus")
        }
    }
    
    private var saveButton: some View {
        Button("Save") {
            guard project == nil else { return }
            context.insert(Project(title: title,
                                   deadline: deadline,
                                   assignees: nil))
            dismiss()
        }
    }
    
    // MARK: - Private Methods
    
    private func saveChanges() {
        project?.title = title
        project?.deadline = deadline
    }
    
    // MARK: - Initializer
    
    init(project: Project? = nil) {
        guard let project else {
            self.project = nil
            self._deadline = .now
            self.hasDueDate = false
            self.title = ""
            return
        }
        self.project = project
        self.title = project.title
        if let dueDate = project.deadline {
            hasDueDate = true
            self._deadline = dueDate
        } else {
            hasDueDate = false
            self._deadline = .now
        }
    }
    
}


// MARK: - Preview
#Preview {
    ProjectDetailView(project: Project(title: "Some Project",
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
