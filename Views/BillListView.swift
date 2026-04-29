import SwiftUI

struct BillListView: View {
    @ObservedObject var viewModel: BillViewModel
    @State private var selectedBill: Bill?

    var body: some View {
        VStack {
            // Summary Card
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    VStack(alignment: .leading, spacing: 5) {
                        Label("Total", systemImage: "sum")
                            .foregroundColor(.gray)
                        Text(String(format: "$%.2f", viewModel.totalAmount))
                            .font(.title)
                            .fontWeight(.bold)
                    }
                    Spacer()
                    VStack(alignment: .leading, spacing: 5) {
                        Label("Unpaid", systemImage: "exclamationmark.circle")
                            .foregroundColor(.orange)
                        Text(String(format: "$%.2f", viewModel.unpaidAmount))
                            .font(.title3)
                            .fontWeight(.semibold)
                    }
                }
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .padding()

            // Bills List
            List {
                ForEach(viewModel.bills.sorted { $0.dueDate < $1.dueDate }) { bill in
                    NavigationLink(destination: BillDetailView(bill: bill, viewModel: viewModel)) {
                        BillRowView(bill: bill, viewModel: viewModel)
                    }
                }
                .onDelete(perform: deleteBills)
            }
        }
    }

    private func deleteBills(offsets: IndexSet) {
        for index in offsets {
            let bill = viewModel.bills.sorted { $0.dueDate < $1.dueDate }[index]
            viewModel.deleteBill(bill)
        }
    }
}

struct BillRowView: View {
    let bill: Bill
    @ObservedObject var viewModel: BillViewModel

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: bill.category.icon)
                .font(.system(size: 24))
                .foregroundColor(.blue)
                .frame(width: 40, height: 40)
                .background(Color(.systemGray6))
                .cornerRadius(8)

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(bill.title)
                        .font(.headline)
                    if bill.isPaid {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                    }
                }
                Text(bill.category.rawValue)
                    .font(.caption)
                    .foregroundColor(.gray)
                Text(bill.dueDate.formatted(date: .abbreviated, time: .omitted))
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text(String(format: "$%.2f", bill.amount))
                    .font(.headline)
                Button(action: { viewModel.togglePaidStatus(bill) }) {
                    Image(systemName: bill.isPaid ? "checkmark.square.fill" : "square")
                        .foregroundColor(bill.isPaid ? .green : .gray)
                }
            }
        }
    }
}

#Preview {
    BillListView(viewModel: BillViewModel())
}

