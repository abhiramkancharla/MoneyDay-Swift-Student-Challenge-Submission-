import SwiftUI

struct SpendView: View {
    
    @EnvironmentObject var appData: AppData
    
    @GestureState var held = false
    @State var minimize = false
    
    @State private var productName: String = ""
    @State private var productCost: String = ""
    @State private var productType: String = "Needs"
    
    @State private var productCostInt: Int = 0
    
    @State private var balance: Int = 0
    @State private var cardStatus: Bool = true
    @State private var showCardStatus: Bool = false
    
    @State private var wantsSpent: Int = 0
    @State private var wantsLimit: Int = 0
    @State private var needsSpent: Int = 0
    @State private var needsLimit: Int = 0
    
    var body: some View {
        
        NavigationView {
            VStack(alignment: .leading) {
                HStack {
                    Text("Use the spend dashboard to keep a record and track your spendings.")
                        .font(.headline)
                        .fontWeight(.light)
                        .padding()
                    Spacer()
                }
                Spacer()
                HStack {
                    Spacer()
                    Text("Press and hold to pay")
                        .font(.title)
                        .padding()
                        .bold()
                    Spacer()
                }
                Spacer()
                
                HStack(alignment: .center) {
                    Spacer()
                    PaymentCard
                        .padding()
                    Spacer()
                }
                HStack(alignment: .center) {
                    Spacer()
                    if showCardStatus {
                        if cardStatus == false {
                            Text("Credit Card Declined")
                                .foregroundStyle(.red)
                                .font(.title2)
                                .bold()
                                .padding()
                        } else {
                            Text("Credit Card Accepted")
                                .foregroundStyle(.green.opacity(0.9))
                                .font(.title2)
                                .bold()
                                .padding()
                        }
                    }
                    Spacer()
                }
                .offset(x: -3)
                Spacer()
                Spacer()
            }
            .onAppear {
                self.balance = appData.Balance
                self.wantsSpent = appData.WantsSpent
                self.wantsLimit = appData.WantsSpending
                self.needsSpent = appData.NeedsSpent
                self.needsLimit = appData.NeedsSpending
            }
            .navigationTitle("Spend")
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
    
    @ViewBuilder
    var PaymentCard: some View {
        
        let startRadius: CGFloat = 0
        let endRadius: CGFloat = 200
        
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .frame(width: 450, height: 275)
                .foregroundStyle(.white)
                .zIndex(0)
                .scaleEffect(held ? 0.8:1)
                .animation(.easeInOut(duration: 0.2), value: minimize)
            
            VStack(alignment: .leading) {
                Spacer()
                HStack {
                    HStack {
                        Image(systemName: "apple.logo")
                            .font(.largeTitle)
                            .padding([.top], 20)
                            .offset(x: 30)
                            .opacity(0.7)
                        Text("Apple Card")
                            .padding([.bottom, .trailing], -20)
                            .padding([.leading], 40)
                            .opacity(0.7)
                            .offset(y: 2)
                            .bold()
                        Spacer()
                        Spacer()
                    }
                    .frame(width: 250, height: 25)
                    .padding()
                    Spacer()
                }
                Spacer()
                Spacer()
                HStack {
                    Text("Product:")
                        .opacity(0.7)
                        .bold()
                        .padding()
                    TextField("Product Name", text: $productName)
                        .keyboardType(.alphabet)
                        .opacity(0.7)
                        .padding()
                    Spacer()
                }
                .frame(height: 10)
                .padding()
                
                HStack {
                    Text("Price:")
                        .opacity(0.7)
                        .bold()
                        .padding()
                    TextField("Product Price", text: $productCost)
                        .keyboardType(.numberPad)
                        .opacity(0.7)
                        .padding()
                        .onChange(of: productCost) { oldValue, newValue in
                            if let newCost = Int(newValue) {
                                productCostInt = newCost
                            } else {
                                productCostInt = 0
                            }
                        }
                    Spacer()
                }
                .frame(height: 10)
                .padding()
                
                HStack {
                    Text("Type:")
                        .opacity(0.7)
                        .bold()
                        .padding()
                    
                    Picker("Product Type", selection: $productType) {
                        Text("Needs").tag("Needs")
                        Text("Wants").tag("Wants")
                    }
                    .pickerStyle(.segmented)
                    .opacity(0.7)
                    .padding()
                    Spacer()
                }
                .frame(height: 10)
                .padding()
                
                Spacer()
                Spacer()
            }
            .scaleEffect(held ? 0.83:1)
            .animation(.easeInOut(duration: 0.2), value: minimize)
            .zIndex(2)
            .frame(width: 450, height: 275)
            
            
            // Radial Gradient Credits:
            // Mojtaba Hosseini @ stackoverflow
            // Modified by me
            ZStack {
                RadialGradient(
                    colors: [.blue, .blue.opacity(0.9)],
                    center: .bottomLeading,
                    startRadius: startRadius,
                    endRadius: endRadius
                )
                RadialGradient(
                    colors: [.red.opacity(0.3), .red.opacity(0.7)],
                    center: .topTrailing,
                    startRadius: startRadius,
                    endRadius: endRadius
                )
                RadialGradient(
                    colors: [.yellow.opacity(0.6), .yellow.opacity(0.3)],
                    center: .topLeading,
                    startRadius: startRadius,
                    endRadius: endRadius
                )
            }
            .gesture(
                LongPressGesture(minimumDuration: 0.5)
                    .updating($held) { currentState, gestureState, transaction in
                        gestureState = currentState    
                    }
                    .onEnded { value in 
                        if productCostInt <= balance {
                            if self.productType == "Needs" {
                                if needsLimit >= (needsSpent + productCostInt) {
                                    
                                    appData.spendMoney(amount: productCostInt, expense: productType, itemName: productName)
                                    
                                    self.needsSpent = appData.NeedsSpent
                                    
                                    cardStatus = true
                                } else {
                                    cardStatus = false
                                }
                            } else {
                                if wantsLimit >= (wantsSpent + productCostInt) {
                                    
                                    appData.spendMoney(amount: productCostInt, expense: productType, itemName: productName)
                                    
                                    self.wantsSpent = appData.WantsSpent
                                    
                                    cardStatus = true
                                } else {
                                    cardStatus = false
                                }
                            }
                        } else {
                            cardStatus = false
                        }
                        showCardStatus = true
                        minimize.toggle()
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                            showCardStatus = false
                        }
                    }
            )
            .scaleEffect(held ? 0.8:1)
            .animation(.easeInOut(duration: 0.2), value: minimize)
            .frame(width: 450, height: 275)
            .blur(radius: 20)
        }
    }
}

#Preview {
    SpendView()
        .environmentObject(AppData())
}
