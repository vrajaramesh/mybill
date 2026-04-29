import SwiftUI

struct BillDetailView: View {
    let bill: Bill
    @ObservedObject var viewModel: BillViewModel
    @State private var isEditing = false

    var body: some View {
        VStack(spacing: 20) {
            // Header
            VStack(alignment: .center, spacing: 10) {
                Image(systemName: bill.category.icon)
                    .font(.system(size: 50))
                    .foregroundColor(.blue)

                Text(bill.title)
                    .font(.title2)
                    .fontWeight(.bold)

                Text(String(format: "$%.2f", bill.amount))
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.green)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(10)

            // Details
            VStack(alignment: .leading, spacing: 15) {
                DetailRow(label: "Category", value: bill.category.rawValue)
                DetailRow(label: "Due Date", value: bill.dueDate.formatted(date: .long, time: .omitted))
                DetailRow(label: "Status", value: bill.isPaid ? "Paid" : "Unpaid")

                if !bill.notes.isEmpty {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Notes")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        Text(bill.notes)
                            .font(.body)
                            .foregroundColor(.gray)
                    }
                }
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(10)

            // Actions
            HStack(spacing: 12) {
                Button(action: { viewModel.togglePaidStatus(bill) }) {
                    Label(bill.isPaid ? "Mark Unpaid" : "Mark Paid", systemImage: bill.isPaid ? "square" : "checkmark.circle.fill")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }

                Button(action: {
                    viewModel.deleteBill(bill)
                }, label: {
                    Label("Delete", systemImage: "trash.fill")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                })
            }
            .padding()

            Spacer()
        }
        .navigationTitle("Bill Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct DetailRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .font(.subheadline)
                .foregroundColor(.gray)
            Spacer()
            Text(value)
                .font(.subheadline)
                .fontWeight(.semibold)
        }
    }
}

#Preview {
    NavigationView {
        BillDetailView(bill: Bill(title: "Sample Bill", amount: 100.0, dueDate: Date(), category: .utilities), viewModel: BillViewModel())
    }
}

