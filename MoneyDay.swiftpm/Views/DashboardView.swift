import SwiftUI

struct DashboardView: View {
    
    @StateObject private var appData = AppData()
    var body: some View {
        NavigationView {
            ZStack {
                VStack {
                    VStack {
                        HStack {
                            // Revenue
                            CardOptionView(logoName: "dollarsign.circle.fill", text: "Budget", borderColor: .green.opacity(0.05), bgColor: .green, txtColor: .green, targetView: {AnyView(IncomeView())})
                                .environmentObject(appData)
                                .frame(width: 150, height: 150)
                                .padding()
                            
                            // Costs
                            CardOptionView(logoName: "creditcard.fill", text: "Expenses", borderColor: .red.opacity(0.05), bgColor: .red, txtColor: .red, targetView: {AnyView(ExpensesView())})
                                .environmentObject(appData)
                                .frame(width: 150, height: 150)
                                .padding()
                        }
                        .padding()
                    }
                    
                    VStack {
                        HStack {
                            // Revenue
                            CardOptionView(logoName: "info", text: "Analytics", borderColor: .blue.opacity(0.05), bgColor: .blue, txtColor: .blue, targetView: {AnyView(AnalyticsView())})
                                .environmentObject(appData)
                                .frame(width: 150, height: 150)
                                .padding()
                            
                            // Costs
                            CardOptionView(logoName: "creditcard.circle.fill", text: "Spend", borderColor: .red.opacity(0.05), bgColor: .orange, txtColor: .orange, targetView: {AnyView(SpendView())})
                                .environmentObject(appData)
                                .frame(width: 150, height: 150)
                                .padding()
                        }
                        .padding()
                    }
                    
                    CardOptionView(logoName: "book", text: "Tips", borderColor: .purple.opacity(0.05), bgColor: .purple, txtColor: .purple, targetView: {AnyView(TipsView())})
                        .environmentObject(appData)
                        .frame(width: 350, height: 150)
                        .padding()
                }
                .navigationTitle("Dashboard")
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

#Preview {
    DashboardView()
}
