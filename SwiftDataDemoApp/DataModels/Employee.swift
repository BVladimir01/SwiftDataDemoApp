//
//  Employee.swift
//  SwiftDataDemoApp
//
//  Created by Vladimir on 04.09.2025.
//

import SwiftData
import Foundation

@Model
class Employee {
    
    @Attribute(.unique) var id: UUID
    var name: String
    var team: Team?
    @Relationship(deleteRule: .nullify) var projects: [Project]
    
    init(name: String, team: Team? = nil, projects: [Project]? = []) {
        self.id = UUID()
        self.name = name
        self.team = team
        self.projects = projects ?? []
    }

}
