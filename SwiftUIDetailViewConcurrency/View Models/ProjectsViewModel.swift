import Combine
#if DEBUG
class ProjectsViewModel: ObservableObject {
    @Published var projects: [Project] = []
    @Published var isLoading: Bool = false
    let projectService: ProjectService
    
    init(projectService: ProjectService) {
        self.projectService = projectService
    }
    
    func loadProjects() {
        Task {
            isLoading = true
            let fetchedProjects = await projectService.fetchProjects()
            projects = fetchedProjects
            isLoading = false
        }
    }
}
#else

enum LoadingState: Equatable {
    case idle
    case loading
    case success
    case failure
}

class ProjectsViewModel: ObservableObject {
    @Published var projects: [Project] = []
    @Published var loadingState: LoadingState = .idle
    @Published var searchText: String = ""
    
    var filteredProjects: [Project] {
        if searchText.isEmpty {
            return projects
        } else {
            return projects.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    private let projectService: ProjectService
    
    init(projectService: ProjectService) {
        self.projectService = projectService
    }
    
    @MainActor
    func loadProjects() async {
        guard loadingState != .loading else { return }
        loadingState = .loading
        do {
            let fetchedProjects = await projectService.fetchProjects()
            projects = fetchedProjects
            loadingState = .success
        } catch {
            loadingState = .failure
        }
    }
}

#endif
