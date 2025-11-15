import Foundation

struct RokuDevice: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let host: String
}
