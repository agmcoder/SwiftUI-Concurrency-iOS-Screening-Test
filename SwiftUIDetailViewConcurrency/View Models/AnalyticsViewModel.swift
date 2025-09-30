import Combine

#if DEBUG
class AnalyticsViewModel: ObservableObject {
    @Published var analyticsDetails: [AnalyticsDetails] = []
    @Published var recentProjects: [Project] = []
    @Published var isLoading: Bool = false
    let analyticsService: AnalyticsService
    let projectService: ProjectService

    init(analyticsService: AnalyticsService, projectService: ProjectService) {
        self.analyticsService = analyticsService
        self.projectService = projectService
    }

    func loadAnalytics() {
        Task {
            isLoading = true
            let details = await analyticsService.fetchAnalyticsDetails()
            let projects = await projectService.fetchProjects()
            analyticsDetails = details
            recentProjects = projects
            isLoading = false
        }
    }
}

#else
class AnalyticsViewModel: ObservableObject {
    @Published var analyticsDetails: [AnalyticsDetails] = []
    @Published var recentProjects: [Project] = []
    @Published var loadingState: LoadingState = .idle
    let analyticsService: AnalyticsService
    let projectService: ProjectService

    init(analyticsService: AnalyticsService, projectService: ProjectService) {
        self.analyticsService = analyticsService
        self.projectService = projectService
    }
    
    @MainActor
    func loadContent() async {
        do {
            guard loadingState != .loading else { return }
            loadingState = .loading
            async let projects = projectService.fetchProjects()
            async let details = analyticsService.fetchAnalyticsDetails()
            let fetchedProjects = try await projects
            let fetchedDetails = try await details

            recentProjects = fetchedProjects
            analyticsDetails = fetchedDetails
            loadingState = .success
        } catch {
            loadingState = .failure
        }
    }
}
#endif
