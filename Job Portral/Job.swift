import Foundation

struct Job: Identifiable {
    let id = UUID()
    let title: String
    let company: String
    let location: String
    let salary: String
    let description: String
}
