import SwiftUI
import Charts

struct IncomeView: View {
    
    @Environment(\.presentationMode) var presentationMode
    
    @EnvironmentObject var appData: AppData
    
    @State private var income: Int = 1
    
    @State private var needsBudget: Int = 0
    @State private var wantsBudget: Int = 0
    @State private var needsBudgetStr: String = ""
    @State private var wantsBudgetStr: String = ""
    
    @State private var incomeStr: String = ""
    @State private var selectedBudget: String = "mo"
    
    let budgetOptions = ["wk", "mo", "yr"]
    
    @State private var showDashboard = false
    
    var body: some View {
        
        NavigationView {
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    VStack {
                        // Changed values below to reload previews, change the values back when running the app
                        
                        Spacer()
                        Text("$\(appData.Income)") // appData.Income
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(.green)
                        HStack {
                            Spacer()
                            Text("/\(appData.BudgetType)") // appData.BudgetType
                                .offset(x: 50)
                            Spacer()
                        }
                        
                        Spacer()
                        Spacer()
                        Spacer()
                        VStack {
                            HStack {
                                Spacer()
                                VStack {
                                    Text("Needs")
                                        .font(.largeTitle)
                                        .bold()
                                        .foregroundStyle(.pink)
                                        .padding()
                                    HStack {
                                        Text("$\(appData.NeedsSpending)") // appData.NeedsSpending
                                            .font(.title)
                                            .bold()
                                        Text("/\(appData.BudgetType)") // appData.BudgetType
                                    }
                                }
                                .padding()
                                
                                Spacer()
                                VStack {
                                    Text("Wants")
                                        .font(.largeTitle)
                                        .bold()
                                        .foregroundStyle(.brown)
                                        .padding()
                                    HStack {
                                        Text("$\(appData.WantsSpending)") // appData.WantsSpending
                                            .font(.title)
                                            .bold()
                                        Text("/\(appData.BudgetType)") // appData.BudgetType
                                    }
                                }
                                .padding()
                                
                                Spacer()
                            }
                            Spacer()
                        }
                        .frame(maxWidth: 500, maxHeight: 30)
                        .offset(y: -100)
                        Spacer()
                        Spacer()
                    }
                    Spacer()
                }
                .offset(y: -50)
                Spacer()
                Spacer()
                Spacer()
                Spacer()
                
                VStack {
                    
                    Section {
                        NavigationLink(destination: LearnBudgetingView(), label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 10)
                                    .foregroundColor(.pink)
                                
                                HStack {
                                    
                                    Image(systemName: "book.fill")
                                        .foregroundStyle(.white)
                                        .offset(x: -33)
                                    Text("Learn")
                                        .foregroundColor(.white)
                                        .bold()
                                }
                            }
                            .frame(width: 500, height: 45)
                        })
                    }
                    
                    Section {
                        NavigationLink(destination: incomeManager, label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 10)
                                    .foregroundColor(.green)
                                
                                HStack {
                                    Image(systemName: "plus.circle.fill")
                                        .foregroundStyle(.white)
                                    Text("Create Budget")
                                        .foregroundColor(.white)
                                        .bold()
                                }
                            }
                            .frame(width: 500, height: 45)
                        })
                    }
                    Section {
                        Button {
                            appData.setIncome(income: Int(incomeStr) ?? 0)
                            appData.setBudgetType(type: selectedBudget)
                            presentationMode.wrappedValue.dismiss()
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 10)
                                    .foregroundStyle(.orange.opacity(0.9))
                                
                                HStack {
                                    Spacer()
                                    Spacer()
                                    Image(systemName: "folder.fill")
                                        .foregroundStyle(.white)
                                        .offset(x: 30)
                                    Spacer()
                                    Text("Save")
                                        .foregroundColor(.white)
                                        .bold()
                                    Spacer()
                                    Spacer()
                                    Spacer()
                                }
                            }
                            .frame(width: 500, height: 45)
                            .padding([.bottom])
                            .shadow(color: Color.orange.opacity(0.4), radius: 10, x: 5, y: 5)
                            .shadow(color: Color.red.opacity(0.3), radius: 10, x: -5, y: -5)
                        }
                    }
                }
            }
            .navigationTitle("Budget")
            .navigationBarBackButtonHidden(true)
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
    
    @ViewBuilder
    var incomeManager: some View {
        
        Form {
            Section {
                // Budget = Income
                Text("Budget")
                TextField("Enter Budget", text: $incomeStr)
                    .keyboardType(.numberPad)
                    .onChange(of: incomeStr) { oldValue, newValue in
                        if let newIncome = Int(newValue) {
                            income = newIncome
                            appData.setIncome(income: income)
                        } else {
                            income = 0
                        }
                    }
                    .onSubmit {
                        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                        
                    }
            }
            
            Section {
                Text("Needs")
                Text("Enter a budget to fullfil your needs. Needs include basic food and groceries")
                TextField("Enter Budget", text: $needsBudgetStr)
                    .keyboardType(.numberPad)
                    .onChange(of: needsBudgetStr) { oldValue, newValue in
                        if let newNeeds = Int(newValue) {
                            needsBudget = newNeeds
                            appData.setNeedsSpending(spending: needsBudget)
                        } else {
                            needsBudget = 0
                        }
                    }
                    .onSubmit {
                        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                        
                    }
            }
            
            Section {
                Text("Wants")
                Text("Enter a budget to fullfil your wants. Wants account for preferences and entertainment like subscriptions and coffee.")
                TextField("Enter Budget", text: $wantsBudgetStr)
                    .keyboardType(.numberPad)
                    .onChange(of: wantsBudgetStr) { oldValue, newValue in
                        if let newWants = Int(newValue) {
                            wantsBudget = newWants
                            appData.setWantsSpending(spending: wantsBudget)
                        } else {
                            wantsBudget = 0
                        }
                    }
                    .onSubmit {
                        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                        
                    }
            }
            
            Section {
                Text("Budget Type")
                Picker("Chose a budget", selection: $selectedBudget) {
                    ForEach(budgetOptions, id: \.self) { option in
                        Text(option)
                    }
                }
                .onChange(of: selectedBudget) { oldValue, newValue in
                    appData.setBudgetType(type: selectedBudget)
                }
                .onSubmit {
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                    
                }
                .pickerStyle(.segmented)
                .padding()
            }
        }
        .padding()
    }
}

#Preview {
    IncomeView()
}
