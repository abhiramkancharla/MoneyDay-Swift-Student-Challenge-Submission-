import SwiftUI

struct CardTipView: View {
    
    let logoName: String
    let tipName: String
    let nextUpText: String
    let tipContent: String
    let themeColor: Color
    
    var body: some View {
        VStack {
                
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .foregroundColor(themeColor)
                    .opacity(0.05)
                    .border(themeColor.opacity(0.7), width: 3)
                    .cornerRadius(5)
                    .shadow(color: Color.white.opacity(0.8), radius: 20,x: 5, y: 5)
                    .shadow(color: Color.black.opacity(0.3), radius: 20,x: -5, y: -5)
                    .padding()
                
                VStack {
                    Spacer()
                    Image(systemName: logoName)
                        .font(.largeTitle)
                        .foregroundStyle(themeColor)
                        .shadow(color: themeColor.opacity(0.8), radius: 20,x: 5, y: 5)
                        .shadow(color: Color.black.opacity(0.3), radius: 20,x: -5, y: -5)
                        .padding()
                    Text(tipName)
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(themeColor)
                        .shadow(color: themeColor.opacity(0.8), radius: 20,x: 5, y: 5)
                        .shadow(color: Color.black.opacity(0.3), radius: 20,x: -5, y: -5)
                        .padding()
                    HStack {
                        Spacer()
                        Text(tipContent)
                            .fontWeight(.light)
                            .padding([.leading])
                            .padding([.trailing])
                        Spacer()
                    }
                    Spacer()
                    Spacer()
                    Spacer()
                    HStack {
                        Spacer()
                        Text("Next Up: \(nextUpText)")
                            .padding()
                            .foregroundStyle(themeColor)
                            .opacity(0.7)
                    }
                }
                .padding()

            }
            
        }
    }
    
}

#Preview {
    CardTipView(logoName: "dollarsign.circle.fill", tipName: "Saving Up", nextUpText: "Investing", tipContent: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.", themeColor: .green)
}
