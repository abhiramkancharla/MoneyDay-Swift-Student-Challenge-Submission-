import SwiftUI
import Charts

struct AnalyticsView: View {
    
    @EnvironmentObject var appData: AppData
    
    @State private var wantsSpent: Int = 0
    @State private var needsSpent: Int = 0
    
    @State private var wantsLimit: Int = 0
    @State private var needsLimit: Int = 0
    
    // For preview purposes
    @State private var needsBreakdown: [budgetInfo] = [
        .init(name: "Spent", value: 100),
        .init(name: "Remaining", value: 50)
    ]
    @State private var wantsBreakdown: [budgetInfo] = [
        .init(name: "Spent", value: 50),
        .init(name: "Remaining", value: 130)
    ]
    @State private var expenseBreakdown: [budgetInfo] = [
        .init(name: "Spent", value: 150),
        .init(name: "Remaining", value: 180)
    ]
    // Preview purpose end
    
    var body: some View {
        NavigationView {
            VStack(alignment: .leading) {
                HStack {
                    Text("Visualize your spending using the app's analytics dashboard.")
                        .font(.headline)
                        .fontWeight(.light)
                        .padding()
                    Spacer()
                }
                
                Form {
                    Section {
                        Text("Needs")
                            .bold()
                        Text("Purse: $\(needsLimit - needsSpent)")
                        
                        Chart(needsBreakdown, id: \.name) {need in 
                            SectorMark(
                                angle: .value("Needs", need.value),
                                innerRadius: .ratio(0.7),
                                angularInset: 30
                            )
                            .cornerRadius(4)
                            .foregroundStyle(by: .value("Name", need.name))
                        }
                        .frame(height: 300)
                    }
                    Section {
                        Text("Wants")
                            .bold()
                        Text("Purse: $\(wantsLimit - wantsSpent)")
                        
                        Chart(wantsBreakdown, id: \.name) {want in 
                            SectorMark(
                                angle: .value("Needs", want.value),
                                innerRadius: .ratio(0.7),
                                angularInset: 30
                            )
                            .cornerRadius(4)
                            .foregroundStyle(by: .value("Name", want.name))
                        }
                        .frame(height: 300)
                    }
                    Section {
                        Text("Net Expenditure")
                            .bold()
                        Text("Purse: $\(-wantsSpent - needsSpent + wantsLimit + needsLimit)")
                        
                        Chart(expenseBreakdown, id: \.name) {expense in 
                            SectorMark(
                                angle: .value("Needs", expense.value),
                                innerRadius: .ratio(0.7),
                                angularInset: 30
                            )
                            .cornerRadius(4)
                            .foregroundStyle(by: .value("Name", expense.name))
                        }
                        .frame(height: 300)
                    }
                }
                Spacer()
            }
            .navigationTitle("Analytics")
            .onAppear {
                self.wantsLimit = appData.WantsSpending
                self.needsLimit = appData.NeedsSpending
                
                self.wantsSpent = appData.WantsSpent
                self.needsSpent = appData.NeedsSpent
                
                // Comment to see preview
                self.needsBreakdown = [
                    .init(name: "Spent", value: self.needsSpent),
                    .init(name: "Remaining", value: self.needsLimit - self.needsSpent)
                ]
                self.wantsBreakdown = [
                    .init(name: "Spent", value: self.wantsSpent),
                    .init(name: "Remaining", value: self.wantsLimit - self.wantsSpent)
                ]
                self.expenseBreakdown = [
                    .init(name: "Spent", value: self.needsSpent + self.wantsSpent),
                    .init(name: "Remaining", value: self.needsLimit + self.wantsLimit - self.needsSpent - self.wantsSpent)
                ]
                // End
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

#Preview {
    AnalyticsView()
        .environmentObject(AppData())
}
