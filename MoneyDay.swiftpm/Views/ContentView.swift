import SwiftUI

struct ContentView: View {
    
    @State private var showDashboard: Bool = true
    @State private var showingSheet: Bool = true
    
    var body: some View {
        ZStack {
            VStack {
                if showDashboard {
                    DashboardView()
                }
            }
            .padding()
            .onAppear {
                showingSheet = true
            }
            .sheet(isPresented: $showingSheet) {
                GetStartedSheet()
                    .presentationDetents([.large, .large])
                    .presentationDragIndicator(.visible)
            }
        }
    }
}

#Preview {
    ContentView()
}
