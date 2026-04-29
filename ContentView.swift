import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = BillViewModel()
    @State private var showAddBill = false

    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.bills.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "doc.text")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        Text("No Bills Yet")
                            .font(.title2)
                            .fontWeight(.semibold)
                        Text("Start tracking your bills by adding one")
                            .foregroundColor(.gray)
                    }
                } else {
                    BillListView(viewModel: viewModel)
                }

                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button(action: { showAddBill = true }) {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 56))
                                .foregroundColor(.blue)
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("My Bills")
            .sheet(isPresented: $showAddBill) {
                AddBillView(viewModel: viewModel, isPresented: $showAddBill)
            }
        }
    }
}

#Preview {
    ContentView()
}

