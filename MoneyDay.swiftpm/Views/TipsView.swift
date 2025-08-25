import SwiftUI

struct TipsView: View {
    
    @State private var savingsTip: String = "It's important to minimize spending as much as possible save as much as possible so you can both, maximize long term gains and be ready in-case of any emergencies. \n\n Having money saved is crucial, whether it is to pay an unexpected bill or paying a down payment on your future house. \n\nYou can use the budgeting feature of the app to input your income and restrict your spending so you only spend according to your plan."
    
    @State private var bankingTip: String = "Now that you have money saved, you want to put it in a long-term savings account so you can earn interest back on what you saved! \n\nIn short, by putting money in a savings account, the bank pays you back a certain % (usually 0.4-3%) in interest. \n\nThis is a safe yet low yield process so, though it is important, it may not be the primary factor in growing your money."
    
    @State private var investingTip: String = "Inflation is when prices of goods rise. Moderate inflation can result from economic growth, but also from negative factors at times. \n\nSavings accounts are low yield and you'll fall victim to inflation if you don't invest money. What now? \n\nYou should invest money in the economic market through Index Funds that split your money across multiple stocks so your money grows along with the economy."
    
    @State private var stocksTip: String = "Stocks are a form of investment but they could offer a much higher return than Index Funds. \n\nUnlike splitting your money across the market, with stocks, you invest that capital in only one company. Your money either grows/falls depending on how the company is doing. \n\nUnlike IFs that usually grow by 10%, stocks can grow by 50% if not 100% in a few months but same can be said for the negative outcomes."
    
    var body: some View {
        NavigationView {
            
            VStack {
                
                ScrollView(.horizontal) {
                    LazyHStack(spacing: 22) {
                        CardTipView(logoName: "dollarsign.circle.fill", tipName: "Saving Up", nextUpText: "Banking", tipContent: savingsTip, themeColor: .green)
                            .frame(width: 450, height: 550)
                            .scrollTransition(
                                axis: .horizontal
                            ) { content, phase in
                                content
                                    .rotationEffect(.degrees(phase.value * 2.5))
                                    .offset(y: phase.isIdentity ? 0 : 8)
                            }
                        CardTipView(logoName: "banknote.fill", tipName: "Banking", nextUpText: "Investing", tipContent: bankingTip, themeColor: .blue)
                            .frame(width: 450, height: 550)
                            .scrollTransition(
                                axis: .horizontal
                            ) { content, phase in
                                content
                                    .rotationEffect(.degrees(phase.value * 2.5))
                                    .offset(y: phase.isIdentity ? 0 : 8)
                            }
                        CardTipView(logoName: "chart.line.uptrend.xyaxis", tipName: "Investing", nextUpText: "Stocks", tipContent: investingTip, themeColor: .orange)
                            .frame(width: 450, height: 550)
                            .scrollTransition(
                                axis: .horizontal
                            ) { content, phase in
                                content
                                    .rotationEffect(.degrees(phase.value * 2.5))
                                    .offset(y: phase.isIdentity ? 0 : 8)
                            }
                        CardTipView(logoName: "dollarsign.arrow.circlepath", tipName: "Stocks", nextUpText: "You're Done!", tipContent: stocksTip, themeColor: .pink)
                            .frame(width: 450, height: 550)
                            .scrollTransition(
                                axis: .horizontal
                            ) { content, phase in
                                content
                                    .rotationEffect(.degrees(phase.value * 2.5))
                                    .offset(y: phase.isIdentity ? 0 : 8)
                            }
                    }
                    .scrollTargetLayout()
                }
                .contentMargins(.horizontal, 44)
                .scrollTargetBehavior(.paging)
                .padding()
                
                Spacer()
                
            }
            .navigationTitle("Tips")
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

#Preview {
    TipsView()
}
