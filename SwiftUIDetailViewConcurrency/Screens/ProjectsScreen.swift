import SwiftUI

#if DEBUG
struct ProjectsScreen: View {
    @EnvironmentObject var coordinator: MainCoordinator
    @State private var searchText = ""
    @State private var loaderProgress: Float = 0.0
    @ObservedObject private var viewModel: ProjectsViewModel

    init(viewModel: ProjectsViewModel) {
        _viewModel = ObservedObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            if viewModel.isLoading {
                Loader(progress: $loaderProgress, animated: true)
                    .frame(width: 64, height: 64)
            } else {
                List {
                    Section {
                        ForEach(filteredProjects) { project in
                            NavigationLink(value: project) {
                                ProjectRowView(project: project)
                            }
                        }
                    }
                }
                .searchable(text: $searchText, prompt: "Search Projects...")
                .navigationTitle("Projects")
                .navigationDestination(for: Project.self) { project in
                    ProjectDetailScreen(project: project)
                }
                .navigationDestination(for: WorkItem.self) { item in
                    WorkItemDetailView(item: item)
                }
            }
        }
        .onAppear { viewModel.loadProjects() }
    }

    var filteredProjects: [Project] {
        if searchText.isEmpty {
            return viewModel.projects
        } else {
            return viewModel.projects.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }
}

#else
struct ProjectsScreen: View {
    @State private var hasAppeared = false
    @EnvironmentObject var coordinator: BaseCoordinator
    @ObservedObject private var viewModel: ProjectsViewModel
    
    init(viewModel: ProjectsViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        NavigationStack(path: $coordinator.projectsCoordinator.path) {
            Group {
                if viewModel.loadingState == .idle {
                    Loader()
                } else {
                    contentView
                }
            }
            .navigationTitle("Projects")
            .searchable(text: $viewModel.searchText, prompt: "Search Projects...")
        }
        .task(id: viewModel.loadingState) {
            if viewModel.loadingState == .idle {
                await viewModel.loadProjects()
            }
        }
        .refreshable {
            await viewModel.loadProjects()
        }
    }
    
    private var contentView: some View {
        List {
            Section {
                ForEach(viewModel.filteredProjects) { project in
                    NavigationLink(value: project) {
                        ProjectRowView(project: project)
                    }
                }
            }
        }
        .navigationDestination(for: Project.self) { project in
            ProjectDetailScreen(project: project)
        }
        .navigationDestination(for: WorkItem.self) { item in
            WorkItemDetailView(item: item)
        }
    }
}
// MARK: - Previews
#Preview {
    let viewModel = ProjectsViewModel(projectService: MockProjectService())
    return ProjectsScreen(viewModel: viewModel)
        .environmentObject(BaseCoordinator.shared)
}
#endif

