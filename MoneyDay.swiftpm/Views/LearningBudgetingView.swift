import SwiftUI
import Charts

struct budgetInfo {
    let name: String
    let value: Int
}

struct LearnBudgetingView: View {
    
    @State private var budgetBreakdown: [budgetInfo] = [
        .init(name: "Needs", value: 50),
        .init(name: "Wants", value: 30),
        .init(name: "Savings", value: 20)
    ]
    
    private var budgetReason: String = "Budgeting is a key factor in your personal finance. Most who are financially stable, use budgeting to help them reach their financial goals by organizing and visualizing their needs, wants and savings. Budgeting will allow you to be significantly more involved and responsible in your spending."
    
    private var waysToBudget: String = "There are multiple ways to budget. One of the few prominent methods to budget money is the 50/30/20 rule, where 50% of your budget goes to Needs, 30% goes to wants and the remaining 20% goes to savings. Have a look at the bar chart below:"
    
    var body: some View {
        
        NavigationView {
            VStack {
                HStack {
                    VStack {
                        HStack {
                            Text("Why learn budgeting?")
                                .font(.title)
                                .bold()
                                .foregroundStyle(.orange)
                                .padding()
                            Spacer()
                        }
                        Text(budgetReason)
                            .font(.headline)
                            .fontWeight(.light)
                            .padding()
                    }
                    Spacer()
                }
                
                HStack {
                    VStack(alignment: .leading) {
                        HStack {
                            Text("What are some ways to budget?")
                                .font(.title)
                                .bold()
                                .foregroundStyle(.orange)
                                .padding()
                            Spacer()
                        }
                        Text(waysToBudget)
                            .font(.headline)
                            .fontWeight(.light)
                            .padding()
                        
                        VStack(alignment: .leading) {
                            Text("Budget Plan A")
                                .font(.title2)
                                .bold()
                                .padding()
                            Text("50/30/20 Rule")
                                .offset(y: -20)
                                .font(.subheadline)
                                .foregroundStyle(.gray)
                                .padding()
                        }
                        
                        HStack {
                            Chart(budgetBreakdown, id: \.name) {breakdown in
                                BarMark(
                                    x: .value("Budget", breakdown.value),
                                    stacking: .normalized
                                )
                                .foregroundStyle(by: .value("Name", breakdown.name))
                            }
                            .frame(width: 400, height: 100)
                            .padding()
                            Spacer()
                        }
                        .offset(y: -10)
                        
                    }
                }
                Spacer()
            }
            .navigationTitle("Learn")
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

#Preview {
    LearnBudgetingView()
}
