import SwiftUI

struct AddBillView: View {
    @ObservedObject var viewModel: BillViewModel
    @Binding var isPresented: Bool

    @State private var title: String = ""
    @State private var amount: String = ""
    @State private var dueDate: Date = Date()
    @State private var category: BillCategory = .utilities
    @State private var notes: String = ""

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Bill Information")) {
                    TextField("Bill Title", text: $title)

                    HStack {
                        Text("$")
                        TextField("Amount", text: $amount)
                            .keyboardType(.decimalPad)
                    }

                    DatePicker("Due Date", selection: $dueDate, displayedComponents: .date)
                }

                Section(header: Text("Category")) {
                    Picker("Category", selection: $category) {
                        ForEach(BillCategory.allCases, id: \.self) { category in
                            Label(category.rawValue, systemImage: category.icon).tag(category)
                        }
                    }
                }

                Section(header: Text("Notes")) {
                    TextEditor(text: $notes)
                        .frame(height: 100)
                }
            }
            .navigationTitle("Add New Bill")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveBill()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty || amount.isEmpty)
                }
            }
        }
    }

    private func saveBill() {
        guard let billAmount = Double(amount) else { return }

        let bill = Bill(
            title: title,
            amount: billAmount,
            dueDate: dueDate,
            category: category,
            notes: notes
        )

        viewModel.addBill(bill)
        isPresented = false
    }
}

#Preview {
    AddBillView(viewModel: BillViewModel(), isPresented: .constant(true))
}

