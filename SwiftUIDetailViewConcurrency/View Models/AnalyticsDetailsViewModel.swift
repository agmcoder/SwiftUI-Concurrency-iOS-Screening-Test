import Combine

#if DEBUG
class AnalyticsDetailsViewModel: ObservableObject {
    @Published var recentProjects: [Project] = []
    @Published var isLoading: Bool = false
    let projectService: ProjectService

    init(projectService: ProjectService) {
        self.projectService = projectService
    }

    func loadRecentProjects() {
        Task {
            isLoading = true
            let projects = await projectService.fetchProjects()
            recentProjects = projects
            isLoading = false
        }
    }
}

#else
class AnalyticsDetailsViewModel: ObservableObject {
    @Published var recentProjects: [Project] = []
    @Published var loadingState: LoadingState = .idle
    let projectService: ProjectService
    
    init(projectService: ProjectService) {
        self.projectService = projectService
    }
    
    @MainActor
    func loadRecentProjects() async {
            do {
                loadingState = .loading
                defer { loadingState = .idle  }
                let projects = await projectService.fetchProjects()
                recentProjects = projects
            } catch {
                loadingState = .failure
            }
    }
}
#endif
