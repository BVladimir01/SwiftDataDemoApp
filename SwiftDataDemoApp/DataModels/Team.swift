//
//  Team.swift
//  SwiftDataDemoApp
//
//  Created by Vladimir on 04.09.2025.
//

enum Team: String, Codable, CaseIterable, Identifiable, Comparable {
    
    case development = "Development"
    case design = "Design"
    case marketing = "Marketing"
    case qa = "QA"
    
    var id: Self { self }
    
    static func < (lhs: Team, rhs: Team) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
    
}
