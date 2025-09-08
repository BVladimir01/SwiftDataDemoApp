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
    
    @Attribute(.unique) var id: UUID
    var title: String
    var deadline: Date?
    @Relationship(inverse: \Employee.projects) var assignees: [Employee]
    
    init(title: String, deadline: Date? = nil, assignees: [Employee]? = []) {
        self.id = UUID()
        self.title = title
        self.deadline = deadline
        self.assignees = assignees ?? []
    }
    
}
