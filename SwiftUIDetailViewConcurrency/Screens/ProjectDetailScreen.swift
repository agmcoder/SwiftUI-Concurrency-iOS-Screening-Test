import SwiftUI

#if DEBUG
struct ProjectDetailScreen: View {
    let project: Project
    @EnvironmentObject var coordinator: MainCoordinator

    var body: some View {
        List {
            Section("Items") {
                ForEach(project.items) { item in
                    NavigationLink(value: item) {
                        WorkItemRowView(item: item)
                    }
                }
            }
        }
        .navigationTitle(project.name)
    }
}

#else
struct ProjectDetailScreen: View {
    let project: Project

    var body: some View {
        List {
            Section("Items") {
                ForEach(project.items) { item in
                    NavigationLink(value: item) {
                        WorkItemRowView(item: item)
                    }
                }
            }
        }
        .navigationTitle(project.name)
    }
}

#Preview {
    ProjectDetailScreen(project: mockProjects.first!).environmentObject(BaseCoordinator.shared)
}

#endif