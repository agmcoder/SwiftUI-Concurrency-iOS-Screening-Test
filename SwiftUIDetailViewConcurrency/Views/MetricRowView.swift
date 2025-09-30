import SwiftUI

struct MetricRowView: View {
    let details: AnalyticsDetails

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(details.title)
                        .font(.headline)
                    Spacer()
                    Text("\(details.value)")
                        .font(.title2.bold())
                }
                HStack {
                    Text(details.period)
                    Spacer()
                    Text(details.trend)
                        .foregroundColor(details.trend.contains("↑") ? .green : .red)
                }
                .font(.caption)
                .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}
//  preview
#Preview {
    Group {
        MetricRowView(details: AnalyticsDetails(id: 10, title: "Title", value: 34, trend: "+5%", period: "Last Week"))
        MetricRowView(details: AnalyticsDetails(id:11 ,title: "Title", value: 54, trend: "-", period: "Last Week"))
    }
}
