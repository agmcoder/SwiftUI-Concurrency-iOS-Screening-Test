import SwiftUI
#if DEBUG
class MainCoordinator: ObservableObject {
    @Published var path = NavigationPath()

    func navigateToProject(_ project: Project) {
        path.append(project)
    }

    func navigateToWorkItem(_ item: WorkItem) {
        path.append(item)
    }

    func navigateToAnalytics(_ details: AnalyticsDetails) {
        path.append(details)
    }

    func popToRoot() {
        path.removeLast(path.count)
    }
}

#else
enum TabRoute: Hashable {
    case projects
    case analytics
}

// MARK: - Main Coordinator (Root level coordinator)
class BaseCoordinator: ObservableObject {
    static let shared = BaseCoordinator()
    
    @Published var selectedTab: TabRoute = .projects
    @Published var projectsCoordinator: ProjectsCoordinator = ProjectsCoordinator()
    @Published var analyticsCoordinator: AnalyticsCoordinator = AnalyticsCoordinator()
 
}

class ProjectsCoordinator {
    @Published var path: NavigationPath = NavigationPath() {
        didSet {
            print("Projects path updated: \(path.count) items")
        }
    }
    
    
}

class AnalyticsCoordinator {
    @Published var path: NavigationPath = NavigationPath() {
        didSet {
            print("Analytics path updated: \(path.count) items")
        }
    }
}

#endif
