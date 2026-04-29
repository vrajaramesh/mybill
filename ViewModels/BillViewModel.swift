import Foundation
import Combine

class BillViewModel: ObservableObject {
    @Published var bills: [Bill] = []

    private let userDefaultsKey = "bills"

    init() {
        loadBills()
        if bills.isEmpty {
            addSampleBills()
        }
    }

    func addBill(_ bill: Bill) {
        bills.append(bill)
        saveBills()
    }

    func deleteBill(_ bill: Bill) {
        bills.removeAll { $0.id == bill.id }
        saveBills()
    }

    func updateBill(_ bill: Bill) {
        if let index = bills.firstIndex(where: { $0.id == bill.id }) {
            bills[index] = bill
            saveBills()
        }
    }

    func togglePaidStatus(_ bill: Bill) {
        var updatedBill = bill
        updatedBill.isPaid.toggle()
        updateBill(updatedBill)
    }

    var totalAmount: Double {
        bills.reduce(0) { $0 + $1.amount }
    }

    var paidAmount: Double {
        bills.filter { $0.isPaid }.reduce(0) { $0 + $1.amount }
    }

    var unpaidAmount: Double {
        bills.filter { !$0.isPaid }.reduce(0) { $0 + $1.amount }
    }

    // MARK: - Private Methods

    private func saveBills() {
        if let encoded = try? JSONEncoder().encode(bills) {
            UserDefaults.standard.set(encoded, forKey: userDefaultsKey)
        }
    }

    private func loadBills() {
        if let data = UserDefaults.standard.data(forKey: userDefaultsKey),
           let decoded = try? JSONDecoder().decode([Bill].self, from: data) {
            bills = decoded
        }
    }

    private func addSampleBills() {
        let sampleBills = [
            Bill(title: "Electricity Bill", amount: 150.0, dueDate: Date().addingTimeInterval(86400 * 5), category: .utilities),
            Bill(title: "Internet Bill", amount: 49.99, dueDate: Date().addingTimeInterval(86400 * 10), category: .internet),
            Bill(title: "Phone Bill", amount: 89.0, dueDate: Date().addingTimeInterval(86400 * 3), category: .phone)
        ]
        bills = sampleBills
        saveBills()
    }
}

