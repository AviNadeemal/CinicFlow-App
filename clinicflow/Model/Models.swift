//
//  Models.swift
//  clinicflow
//
//  Created  on 2026-03-04.
//

// Models.swift
// Clinic Flow – Data Models & Mock Data

import SwiftUI

// MARK: - User Model
struct User: Codable {
    var id: String = UUID().uuidString
    var fullName: String
    var email: String
    var phone: String
    var dateOfBirth: Date
    var gender: String
    var nicNumber: String
    var bloodType: String
    var patientID: String
    var allergies: String
    var medications: String
    var chronicConditions: [String]
    var insuranceProvider: String?
    var insurancePolicyNumber: String?

    static let mock = User(
        fullName: "ANS Nadeemal",
        email: "ans@email.com",
        phone: "+94 77 123 4567",
        dateOfBirth: Calendar.current.date(from: DateComponents(year: 1990, month: 1, day: 15))!,
        gender: "Male",
        nicNumber: "901234567V",
        bloodType: "A+",
        patientID: "CF-20260001",
        allergies: "Penicillin",
        medications: "Metformin 500mg",
        chronicConditions: ["Diabetes"],
        insuranceProvider: "AIA Health",
        insurancePolicyNumber: "AIA-LK-84521"
    )
}

// MARK: - Appointment Model
struct Appointment: Identifiable, Codable {
    let id: String
    let doctorName: String
    let doctorEmoji: String
    let department: String
    let date: Date
    let time: String
    let room: String
    let floor: String
    let token: String
    let status: AppointmentStatus
    let fee: Int

    enum AppointmentStatus: String, Codable {
        case confirmed = "Confirmed"
        case pending = "Pending"
        case completed = "Completed"
        case cancelled = "Cancelled"

        var color: Color {
            switch self {
            case .confirmed: return .cfBlue
            case .pending: return .cfOrange
            case .completed: return .cfGreen
            case .cancelled: return .cfRed
            }
        }
    }

    static let mockList: [Appointment] = [
        Appointment(
            id: UUID().uuidString,
            doctorName: "Dr. Nimal Perera",
            doctorEmoji: "👨‍⚕️",
            department: "Cardiology",
            date: Calendar.current.date(byAdding: .day, value: 6, to: Date())!,
            time: "10:30 AM",
            room: "204",
            floor: "2nd",
            token: "C-12",
            status: .confirmed,
            fee: 2500
        ),
        Appointment(
            id: UUID().uuidString,
            doctorName: "Dr. Amara Silva",
            doctorEmoji: "👩‍⚕️",
            department: "General OPD",
            date: Date(),
            time: "2:30 PM",
            room: "102",
            floor: "Ground",
            token: "OPD-047",
            status: .confirmed,
            fee: 1500
        ),
    ]
}

// MARK: - Queue Token Model
struct QueueToken: Identifiable {
    let id: String
    let tokenNumber: String
    let department: String
    let doctorName: String
    let currentNumber: Int
    let myPosition: Int
    let estimatedWaitMinutes: Int

    var aheadCount: Int { myPosition - 1 }

    static let mock = QueueToken(
        id: UUID().uuidString,
        tokenNumber: "OPD-047",
        department: "General OPD",
        doctorName: "Dr. Perera",
        currentNumber: 42,
        myPosition: 5,
        estimatedWaitMinutes: 18
    )
}

// MARK: - Invoice Model
struct Invoice: Identifiable {
    let id: String
    let invoiceNumber: String
    let date: Date
    let lineItems: [InvoiceLineItem]
    let insuranceCover: Int
    let patientName: String
    let status: InvoiceStatus

    enum InvoiceStatus { case pending, paid, overdue }

    var subtotal: Int { lineItems.reduce(0) { $0 + $1.amount } }
    var totalDue: Int { subtotal - insuranceCover }

    static let mock = Invoice(
        id: UUID().uuidString,
        invoiceNumber: "INV-2026-0342",
        date: Date(),
        lineItems: [
            InvoiceLineItem(description: "Cardiology Consultation", amount: 2500),
            InvoiceLineItem(description: "Lab Tests (3)", amount: 3200),
            InvoiceLineItem(description: "X-Ray", amount: 1800),
            InvoiceLineItem(description: "Pharmacy", amount: 890),
        ],
        insuranceCover: 2000,
        patientName: "ANS Nadeemal",
        status: .pending
    )
}

struct InvoiceLineItem: Identifiable {
    let id = UUID()
    let description: String
    let amount: Int
}

// MARK: - Health Record Model
struct HealthRecord: Identifiable {
    let id = UUID()
    let title: String
    let type: RecordType
    let date: Date
    let department: String
    let fileSize: String?

    enum RecordType: String {
        case visitSummary = "Visit Summary"
        case labReport = "Lab Report"
        case prescription = "Prescription"
        case xray = "X-Ray"
        case other = "Other"

        var emoji: String {
            switch self {
            case .visitSummary: return "🩺"
            case .labReport: return "🧪"
            case .prescription: return "💊"
            case .xray: return "🫁"
            case .other: return "📋"
            }
        }
    }

    static let mockList = [
        HealthRecord(title: "Last Visit Summary", type: .visitSummary, date: Calendar.current.date(from: DateComponents(year: 2024, month: 12, day: 12))!, department: "General OPD", fileSize: nil),
        HealthRecord(title: "Blood Test Report", type: .labReport, date: Calendar.current.date(from: DateComponents(year: 2024, month: 11, day: 10))!, department: "Laboratory", fileSize: "1.2 MB"),
        HealthRecord(title: "Prescription – Metformin", type: .prescription, date: Calendar.current.date(from: DateComponents(year: 2024, month: 11, day: 10))!, department: "General OPD", fileSize: "0.5 MB"),
    ]
}

// MARK: - Notification Model
struct AppNotification: Identifiable {
    let id = UUID()
    let emoji: String
    let emojiColor: Color
    let title: String
    let message: String
    let time: String
    let isUnread: Bool
    let section: String
}

// MARK: - Clinic Department
extension Department {
    static let all: [Department] = [
        Department(emoji: "❤️", name: "Cardiology", specialty: "Heart & Vascular", availability: "Available", availabilityColor: .cfGreen),
        Department(emoji: "🧠", name: "Neurology", specialty: "Brain & Nervous System", availability: "Available", availabilityColor: .cfGreen),
        Department(emoji: "🦴", name: "Orthopedics", specialty: "Bones & Joints", availability: "3 slots", availabilityColor: .cfOrange),
        Department(emoji: "👁️", name: "Ophthalmology", specialty: "Eye Care", availability: "Available", availabilityColor: .cfGreen),
        Department(emoji: "🌡️", name: "General OPD", specialty: "General Medicine", availability: "Full Today", availabilityColor: .cfRed),
        Department(emoji: "🫁", name: "Pulmonology", specialty: "Lungs & Respiratory", availability: "Available", availabilityColor: .cfGreen),
        Department(emoji: "🦷", name: "Dental", specialty: "Oral Health", availability: "Available", availabilityColor: .cfGreen),
        Department(emoji: "🧬", name: "Dermatology", specialty: "Skin & Hair", availability: "2 slots", availabilityColor: .cfOrange),
    ]
}

// MARK: - Currency formatter
extension Int {
    var lkrFormatted: String { "LKR \(self.formatted())" }
}
