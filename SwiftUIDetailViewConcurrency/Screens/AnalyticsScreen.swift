import SwiftUI

#if DEBUG
struct AnalyticsScreen: View {
    @EnvironmentObject var coordinator: MainCoordinator
    @State private var loaderProgress: Float = 0.0
    @ObservedObject private var viewModel: AnalyticsViewModel

    init(viewModel: AnalyticsViewModel) {
        _viewModel = ObservedObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            if viewModel.isLoading {
                Loader(progress: $loaderProgress, animated: true)
                    .frame(width: 64, height: 64)
            } else {
                List {
                    Section("Key Metrics") {
                        ForEach(viewModel.analyticsDetails) { item in
                            Button {
                                coordinator.navigateToAnalytics(item)
                            } label: {
                                MetricRowView(details: item)
                            }
                        }
                    }
                    Section("Recent Projects") {
                        ForEach(viewModel.recentProjects) { project in
                            NavigationLink(value: project) {
                                Text(project.name)
                            }
                        }
                    }
                }
                .navigationTitle("Analytics")
                .navigationDestination(for: Project.self) { project in
                    ProjectDetailScreen(project: project)
                }
                .navigationDestination(for: WorkItem.self) { item in
                    WorkItemDetailView(item: item)
                }
                .navigationDestination(for: AnalyticsDetails.self) { details in
                    AnalyticsDetailsScreen(
                        details: details,
                        viewModel: AnalyticsDetailsViewModel(projectService: viewModel.projectService)
                    )
                }
            }
        }
        .onAppear { viewModel.loadAnalytics() }
    }
}

#else
struct AnalyticsScreen: View {
    @EnvironmentObject var coordinator: BaseCoordinator
    @ObservedObject private var viewModel: AnalyticsViewModel
    
    init(viewModel: AnalyticsViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        NavigationStack(path: $coordinator.analyticsCoordinator.path) {
            Group {
                if viewModel.loadingState == .idle {
                    Loader()
                } else {
                    ContentView
                }
                
            }
            .navigationTitle("Analytics")

        }
        .task(id: viewModel.loadingState) {
            if viewModel.loadingState == .idle {
                await viewModel.loadContent()
            }
        }
    }
    
    private var ContentView: some View {
        List {
            Section("Key Metrics") {
                ForEach(viewModel.analyticsDetails) { item in
                    NavigationLink(value: item) {
                        MetricRowView(details: item)
                    }
                }
            }
            Section("Recent Projects") {
                ForEach(viewModel.recentProjects) { project in
                    NavigationLink(value: project) {
                        Text(project.name)
                    }
                }
                
            }
            
        }
        .navigationDestination(for: Project.self) { project in
            ProjectDetailScreen(project: project)
        }
        .navigationDestination(for: AnalyticsDetails.self) { details in
            AnalyticsDetailsScreen(
                details: details,
                viewModel: AnalyticsDetailsViewModel(projectService: viewModel.projectService)
            )
        }
        .navigationDestination(for: WorkItem.self) { workItem in
            WorkItemDetailView(item: workItem)
        }
    }
    
}

#Preview {
    AnalyticsScreen(viewModel: AnalyticsViewModel(analyticsService: MockAnalyticsService(), projectService: MockProjectService())).environmentObject(BaseCoordinator.shared)
}
#endif
