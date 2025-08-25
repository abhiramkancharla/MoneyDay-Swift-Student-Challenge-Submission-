import SwiftUI
import Charts

struct ExpenseBreakdown {
    let name: String
    let value: Int
}

struct ExpensesView: View {
    
    @EnvironmentObject var appData: AppData
    
    @State private var income: Int = 1000
    @State private var moneySpent: Int = 500
    @State private var needsSpent: Int = 250
    @State private var wantsSpent: Int = 100
    
    // For preview purposes
    @State private var expenses: [ExpenseBreakdown] = [
        .init(name: "Needs", value: 300),
        .init(name: "Wants", value: 250),
        .init(name: "Savings", value: 100)
    ]
    
    // For preview purposes
    @State private var allItemExpenses: [item] = [
        .init(name: "Coffee", type: "Wants", value: 25),
        .init(name: "Spotify", type: "Wants", value: 50),
        .init(name: "Water", type: "Needs", value: 100),
        .init(name: "Apple Music", type: "Wants", value: 59),
        .init(name: "Gas", type: "Needs", value: 100)
    ]
    
    private var budgetType: String = "mo"
    
    var body: some View {
        
        NavigationView {
            VStack(alignment: .leading) {
                HStack {
                    Text("It's important to keep track and visualize your expenses. The Expenses dashboard will help you gain a deeper understanding of where your money is going. The pie chart below shows your expenses based on your spending.")
                        .padding()
                }
                
                Text("Expenditure")
                    .font(.title2)
                    .bold()
                    .padding()
                
                Chart(expenses, id: \.name) { expense in
                    SectorMark(
                        angle: .value("Expenses", expense.value),
                        innerRadius: .ratio(0.7),
                        angularInset: 20
                    )
                    .cornerRadius(4)
                    .foregroundStyle(by: .value("Name", expense.name))
                }
                .frame(height: 300)
                .padding()
                
                NavigationLink(destination: expenditureList, label: {
                    Text("View detailed breakdown")
                        .fontWeight(.light)
                        .foregroundStyle(.blue)
                        .padding([.leading, .top])
                })
                
                Form {
                    Section {
                        Text("Needs")
                            .bold()
                        Text("$\(needsSpent)")
                    }
                    Section {
                        Text("Wants")
                            .bold()
                        Text("$\(wantsSpent)")
                    }
                    Section {
                        Text("Savings")
                            .bold()
                        Text("$\(income - moneySpent)")
                    }
                }
                
                Spacer()
            }
            .navigationTitle("Expenses")
            .onAppear {
                self.income = appData.Income
                self.moneySpent = appData.MoneySpent
                self.needsSpent = appData.NeedsSpent
                self.wantsSpent = appData.WantsSpent
                
                // Comment to show preview
                self.allItemExpenses = appData.allExpenses
                
                // Comment to show preview
                self.expenses = [
                    .init(name: "Needs", value: self.needsSpent),
                    .init(name: "Wants", value: self.wantsSpent),
                    .init(name: "Savings", value: (self.income - self.needsSpent - self.wantsSpent))
                ]
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
    
    @ViewBuilder
    var expenditureList: some View {
        NavigationView {
            VStack(alignment: .leading) {
                Text("Needs Spending")
                    .foregroundStyle(.blue)
                    .font(.title)
                    .bold()
                    .padding()
                
                Form {
                    ForEach(allItemExpenses.filter {$0.type == "Needs"}, id: \.name) { expense in
                        Section {
                            Text("\(expense.name)")
                                .bold()
                            Text("Cost: $\(expense.value)")
                        }    
                    }
                }
                
                Text("Wants Spending")
                    .foregroundStyle(.green)
                    .bold()
                    .font(.title)
                    .padding()
                
                Form {
                    ForEach(allItemExpenses.filter {$0.type == "Wants"}, id: \.name) { expense in
                        Section {
                            Text("\(expense.name)")
                                .bold()
                            Text("Cost: $\(expense.value)")
                        }    
                    }
                }
                
            }
            .navigationTitle("Expenditure List")
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

#Preview {
    ExpensesView()
        .environmentObject(AppData())
}
