import Foundation

struct PatientInfo: Codable {
    var name: String
    var age: Int
    var diagnosisDate: String

    static let empty = PatientInfo(name: "", age: 0, diagnosisDate: "")
}