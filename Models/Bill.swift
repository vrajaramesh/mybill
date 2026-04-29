import Foundation

struct Bill: Identifiable, Codable {
    let id: UUID
    var title: String
    var amount: Double
    var dueDate: Date
    var category: BillCategory
    var notes: String
    var isPaid: Bool

    init(title: String, amount: Double, dueDate: Date, category: BillCategory, notes: String = "", isPaid: Bool = false) {
        self.id = UUID()
        self.title = title
        self.amount = amount
        self.dueDate = dueDate
        self.category = category
        self.notes = notes
        self.isPaid = isPaid
    }
}

enum BillCategory: String, Codable, CaseIterable {
    case utilities = "Utilities"
    case rent = "Rent"
    case insurance = "Insurance"
    case subscription = "Subscription"
    case phone = "Phone"
    case internet = "Internet"
    case other = "Other"

    var icon: String {
        switch self {
        case .utilities:
            return "bolt.fill"
        case .rent:
            return "house.fill"
        case .insurance:
            return "shield.fill"
        case .subscription:
            return "gift.fill"
        case .phone:
            return "iphone"
        case .internet:
            return "wifi"
        case .other:
            return "ellipsis.circle.fill"
        }
    }
}

