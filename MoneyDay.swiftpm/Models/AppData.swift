import Foundation
import SwiftUI

struct item {
    var name: String
    var type: String
    var value: Int
}

class AppData: ObservableObject {
    
    @Published var Income: Int = 0
    @Published var Expenses: Int = 0
    
    @Published var WantsSpending: Int = 0
    @Published var NeedsSpending: Int = 0
    @Published var ExpensesLimit: Int = 0
    
    @Published var WantsSpent: Int = 0
    @Published var NeedsSpent: Int = 0
    
    @Published var MoneySpent: Int = 0
    @Published var Balance: Int = 0
    
    @Published var BudgetType: String = "mo"
    
    @Published var allExpenses: [item] = []
    
    init() {}
    
    // Setters
    func setIncome(income: Int) {
        self.Income = income
        updateBalance()
    }
    
    func setBudgetType(type: String) {
        self.BudgetType = type
    }
    
    func setWantsSpending(spending: Int) {
        self.WantsSpending = spending
        updateExpenseLimit()
    }
    
    func setNeedsSpending(spending: Int) {
        self.NeedsSpending = spending
        updateExpenseLimit()
    }
    
    func spendMoney(amount: Int, expense: String, itemName: String) {
        self.MoneySpent += amount
        
        if expense == "Needs" {
            self.NeedsSpent += amount
        } else {
            self.WantsSpent += amount
        }
        purchaseItem(itemName: itemName, itemCost: amount, itemType: expense)
        updateBalance()
    }
    
    func purchaseItem(itemName: String, itemCost: Int, itemType: String) {
        let newItem = item(name: itemName, type: itemType, value: itemCost)
        allExpenses.append(newItem)
    }
    
    // Updaters
    func updateExpenseLimit() -> Void {
        self.ExpensesLimit = self.NeedsSpending + WantsSpending
    }
    
    func updateBalance() -> Void {
        self.Balance = self.Income - self.MoneySpent
    }
}

