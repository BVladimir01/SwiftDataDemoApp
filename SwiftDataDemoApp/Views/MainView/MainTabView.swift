//
//  MainTabView.swift
//  SwiftDataDemoApp
//
//  Created by Vladimir on 05.09.2025.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            Tab("Projects", systemImage: "briefcase") {
                ProjectsTabView()
            }
            Tab("Employees", systemImage: "person.3.sequence") {
                EmployeesTabView()
            }
        }
    }
}
