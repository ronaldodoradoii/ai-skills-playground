import Foundation

struct HappyModel: Identifiable, Hashable {
    var id: UUID = UUID()
    var isHappy: Bool
    var note: String
}
