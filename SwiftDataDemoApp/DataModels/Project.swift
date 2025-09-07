//
//  Project.swift
//  SwiftDataDemoApp
//
//  Created by Vladimir on 04.09.2025.
//

import SwiftData
import Foundation

@Model
class Project {
    
    var id: UUID
    var title: String
    var dueDate: Date?
    @Relationship(inverse: \Employee.projects) var assignees: [Employee]
    
    init(title: String, dueDate: Date? = nil, assignees: [Employee]? = []) {
        self.id = UUID()
        self.title = title
        self.dueDate = dueDate
        self.assignees = assignees ?? []
    }
    
}
