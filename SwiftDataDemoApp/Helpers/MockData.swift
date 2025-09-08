//
//  MockData.swift
//  SwiftDataDemoApp
//
//  Created by Vladimir on 07.09.2025.
//

import SwiftData

func fillData(context: ModelContext) {
    var employees: [Employee] = []
    var projects: [Project] = []
    
    let vladimir = Employee(name: "Vladimir", team: .development)
    let alice = Employee(name: "Alice", team: .design)
    let bob = Employee(name: "Bob", team: .marketing)
    let clara = Employee(name: "Clara", team: .qa)
    let david = Employee(name: "David", team: .development)
    employees.append(contentsOf: [vladimir, alice, bob, clara, david])
    
    let firstProject = Project(title: "First Project", deadline: .now.addingTimeInterval(86400)) // +1 day
    let redesign = Project(title: "Redesign Website", deadline: .now.addingTimeInterval(86400 * 7)) // +7 days
    let launchCampaign = Project(title: "Launch Campaign", deadline: .now.addingTimeInterval(86400 * 14)) // +14 days
    let qaSprint = Project(title: "QA Sprint", deadline: .now.addingTimeInterval(86400 * 3)) // +3 days
    projects.append(contentsOf: [firstProject, redesign, launchCampaign, qaSprint])
    
    firstProject.assignees = [vladimir, alice]
    redesign.assignees = [alice, bob, david]
    launchCampaign.assignees = [bob, clara]
    qaSprint.assignees = [clara, david, vladimir]
    
    employees.forEach { context.insert($0) }
    projects.forEach { context.insert($0) }
}
