import SwiftUI

struct GetStartedSheet: View {
    
    @Environment(\.dismiss) var dismiss
    
    @State private var showInstructions: Bool = false
    
    var body: some View {
        VStack {
            
            if !showInstructions {
                Text("MoneyDay")
                    .foregroundColor(.red)
                    .font(.system(size: 50))
                    .bold()
                    .offset(y: 50)
                    .padding()
                
                Text("By Abhiram Kancharla")
                    .foregroundColor(.gray)
                    .padding()
                    .multilineTextAlignment(.center)
                    .font(.system(size: 17))
                    .fontWeight(.bold)
                    .padding()
                
                Text("Start budgeting and spend every dollar wisely with the help of MoneyDay. Learn ways to grow financially stable with your savings.")
                    .multilineTextAlignment(.center)
                    .foregroundColor(.gray)
                    .font(.system(size: 17))
                    .padding()
                    .frame(maxWidth: 400, maxHeight: 100)
                
                Button {
                    // Action
                    showInstructions = true
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .foregroundColor(.blue)
                        
                        Text("Get Started")
                            .foregroundColor(.white)
                            .bold()
                    }
                }
                .frame(width: 350, height: 45)
                .offset(y: 30)
            } else {
                Text("Instructions")
                    .foregroundColor(.red)
                    .font(.system(size: 50))
                    .bold()
                    .offset(y: 50)
                    .padding()
                
                Text("Let's get started!")
                    .foregroundColor(.gray)
                    .padding()
                    .multilineTextAlignment(.center)
                    .font(.system(size: 17))
                    .fontWeight(.bold)
                    .padding()
                
                Text("1. Click the Budget Tab, learn, input your income and budget, and save. \n\n2. Click the Spend Tab, input the product name and price and hold the card to pay. \n\n3. Use the Analytics Tab to visualize your spending and use the Expenses Tab to see what you spent money on. \n\n4. Go to the Tips Tab to learn.")
                    .multilineTextAlignment(.center)
                    .foregroundColor(.gray)
                    .font(.system(size: 17))
                    .padding()
                    .frame(maxWidth: 400, maxHeight: 400)
                
                Button {
                    // Action
                    showInstructions = false
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .foregroundColor(.gray)
                        .opacity(0.2)
                        
                        Text("Back")
                            .foregroundColor(.white)
                            .bold()
                    }
                }
                .frame(width: 350, height: 44)
                .offset(y: 30)
                .padding([.top])
                
                Button {
                    // Action
                    dismiss()
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .foregroundColor(.blue)
                        
                        Text("Continue")
                            .foregroundColor(.white)
                            .bold()
                    }
                }
                .frame(width: 350, height: 45)
                .offset(y: 30)
                .padding([.bottom])
                Spacer()
            }
            

        }
        .frame(height: 600)
    }
}

#Preview {
    GetStartedSheet()
}
