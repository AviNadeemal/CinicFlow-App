//
//  BookingViews.swift
//  clinicflow
//
//  Created on 2026-03-04.
//

import SwiftUI
<<<<<<< HEAD
import Combine // Required for @Published and ObservableObject functionality

// MARK: - Booking State Model
=======
import Combine 

// Booking State Model
>>>>>>> 7a6bda1380034fd0d7c281f3981b8179447380e4
class BookingState: ObservableObject {
    @Published var selectedDepartment: Department?
    @Published var selectedDoctor: Doctor?
    @Published var selectedDate: Date = Calendar.current.date(byAdding: .day, value: 6, to: Date()) ?? Date()
    @Published var selectedTimeSlot: String?
    @Published var visitReason: String = ""
}

struct Department: Identifiable, Hashable {
    let id = UUID()
    let emoji: String
    let name: String
    let specialty: String
    let availability: String
    let availabilityColor: Color
}

struct Doctor: Identifiable, Hashable {
    let id = UUID()
    let emoji: String
    let name: String
    let qualifications: String
    let experience: String
    let rating: Double
    let reviewCount: Int
}

<<<<<<< HEAD
// MARK: - Booking Step 1: Select Department
=======
//  Booking Step 1: Select Department
>>>>>>> 7a6bda1380034fd0d7c281f3981b8179447380e4
struct BookingStep1View: View {
    @StateObject var bookingState = BookingState()
    @State private var searchText = ""
    @State private var navigateNext = false

    let departments = [
        Department(emoji: "❤️", name: "Cardiology", specialty: "Heart & Vascular", availability: "Available", availabilityColor: .cfGreen),
        Department(emoji: "🧠", name: "Neurology", specialty: "Brain & Nervous System", availability: "Available", availabilityColor: .cfGreen),
        Department(emoji: "🦴", name: "Orthopedics", specialty: "Bones & Joints", availability: "3 slots", availabilityColor: .cfOrange),
        Department(emoji: "👁️", name: "Ophthalmology", specialty: "Eye Care", availability: "Available", availabilityColor: .cfGreen),
        Department(emoji: "🌡️", name: "General OPD", specialty: "General Medicine", availability: "Full Today", availabilityColor: .cfRed),
        Department(emoji: "🫁", name: "Pulmonology", specialty: "Lungs & Respiratory", availability: "Available", availabilityColor: .cfGreen),
    ]

    var filtered: [Department] {
        searchText.isEmpty ? departments : departments.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) || $0.specialty.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Step 1 of 4").font(.system(size: 13)).foregroundColor(.cfLabel3)
                    Text("Select Department").font(.system(size: 22, weight: .bold)).tracking(-0.3)
                }
                .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 8)

                StepProgressBar(totalSteps: 4, currentStep: 1).padding(.bottom, 12)

                // Search
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.cfLabel3)
                    TextField("Search departments…", text: $searchText)
                        .font(.system(size: 15))
                }
                .padding(12)
                .background(Color.cfCard)
                .cornerRadius(12)
                .padding(.horizontal, 16)
                .padding(.bottom, 10)

                // Department list
                VStack(spacing: 0) {
                    ForEach(Array(filtered.enumerated()), id: \.element.id) { index, dept in
                        Button {
                            bookingState.selectedDepartment = dept
                            navigateNext = true
                        } label: {
                            HStack(spacing: 12) {
                                CFIconCircle(emoji: dept.emoji, color: .cfBlue)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(dept.name)
                                        .font(.system(size: 17, weight: .semibold))
                                        .foregroundColor(.primary)
                                    Text(dept.specialty)
                                        .font(.system(size: 13))
                                        .foregroundColor(.cfLabel3)
                                }
                                Spacer()
                                CFBadge(text: dept.availability, color: dept.availabilityColor)
                                Image(systemName: "chevron.right")
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundColor(.cfSep)
                            }
                            .padding(.horizontal, 16).padding(.vertical, 14)
                            .background(
                                bookingState.selectedDepartment?.id == dept.id
                                ? Color.cfBlue.opacity(0.04)
                                : Color.cfCard
                            )
                        }
                        if index < filtered.count - 1 {
                            Divider().padding(.leading, 60)
                        }
                    }
                }
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationTitle("New Appointment")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $navigateNext) {
            BookingStep2View(bookingState: bookingState)
        }
    }
}

<<<<<<< HEAD
// MARK: - Booking Step 2: Select Doctor
=======
//  Booking Step 2: Select Doctor
>>>>>>> 7a6bda1380034fd0d7c281f3981b8179447380e4
struct BookingStep2View: View {
    @ObservedObject var bookingState: BookingState
    @State private var navigateNext = false

    let doctors = [
        Doctor(emoji: "👨‍⚕️", name: "Dr. Nimal Perera", qualifications: "MBBS, MD (Cardiology)", experience: "12 yrs exp.", rating: 4.9, reviewCount: 128),
        Doctor(emoji: "👩‍⚕️", name: "Dr. Amara Silva", qualifications: "MBBS, MS (Cardiology)", experience: "8 yrs exp.", rating: 4.7, reviewCount: 85),
        Doctor(emoji: "👨‍⚕️", name: "Dr. Ravi Mendis", qualifications: "MBBS (Cardiology)", experience: "5 yrs exp.", rating: 4.5, reviewCount: 42),
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Step 2 of 4").font(.system(size: 13)).foregroundColor(.cfLabel3)
                    Text("Select Doctor").font(.system(size: 22, weight: .bold)).tracking(-0.3)
                    Text(bookingState.selectedDepartment?.name ?? "Department")
                        .font(.system(size: 13)).foregroundColor(.cfLabel3)
                }
                .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 8)

                StepProgressBar(totalSteps: 4, currentStep: 2).padding(.bottom, 12)

                VStack(spacing: 0) {
                    ForEach(Array(doctors.enumerated()), id: \.element.id) { index, doc in
                        Button {
                            bookingState.selectedDoctor = doc
                            navigateNext = true
                        } label: {
                            HStack(spacing: 12) {
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(Color.cfBlue.opacity(0.08))
                                    .frame(width: 54, height: 54)
                                    .overlay(Text(doc.emoji).font(.system(size: 28)))

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(doc.name)
                                        .font(.system(size: 17, weight: .semibold))
                                        .foregroundColor(.primary)
                                    Text("\(doc.qualifications) · \(doc.experience)")
                                        .font(.system(size: 12))
                                        .foregroundColor(.cfLabel3)
                                    HStack(spacing: 4) {
                                        HStack(spacing: 1) {
                                            ForEach(0..<5) { i in
                                                Image(systemName: i < Int(doc.rating) ? "star.fill" : "star")
                                                    .font(.system(size: 10))
                                                    .foregroundColor(.cfOrange)
                                            }
                                        }
                                        Text("\(doc.rating, specifier: "%.1f") (\(doc.reviewCount) reviews)")
                                            .font(.system(size: 11))
                                            .foregroundColor(.cfLabel3)
                                    }
                                }
                                Spacer()

                                // Radio
                                ZStack {
                                    Circle()
                                        .stroke(bookingState.selectedDoctor?.id == doc.id ? Color.cfBlue : Color.cfSep, lineWidth: 2)
                                        .frame(width: 22, height: 22)
                                    if bookingState.selectedDoctor?.id == doc.id {
                                        Circle().fill(Color.cfBlue).frame(width: 12, height: 12)
                                    }
                                }
                            }
                            .padding(.horizontal, 16).padding(.vertical, 14)
                            .background(bookingState.selectedDoctor?.id == doc.id ? Color.cfBlue.opacity(0.04) : Color.cfCard)
                        }
                        if index < doctors.count - 1 {
                            Divider().padding(.leading, 82)
                        }
                    }
                }
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                .padding(.bottom, 16)

                CFPrimaryButton(
                    title: "Continue with \(bookingState.selectedDoctor?.name ?? "a Doctor")",
                    disabled: bookingState.selectedDoctor == nil
                ) {
                    if bookingState.selectedDoctor != nil { navigateNext = true }
                }
                .padding(.bottom, 40)
            }
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationTitle("New Appointment")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $navigateNext) {
            BookingStep3View(bookingState: bookingState)
        }
    }
}

<<<<<<< HEAD
// MARK: - Booking Step 3: Date & Time
=======
// Booking Step 3: Date & Time
>>>>>>> 7a6bda1380034fd0d7c281f3981b8179447380e4
struct BookingStep3View: View {
    @ObservedObject var bookingState: BookingState
    @State private var navigateNext = false

    let timeSlots = ["9:00 AM", "10:30 AM", "11:00 AM", "2:30 PM", "4:00 PM", "5:00 PM"]
    let bookedSlots = Set(["2:00 PM"])

    let columns = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Step 3 of 4").font(.system(size: 13)).foregroundColor(.cfLabel3)
                    Text("Book Appointment").font(.system(size: 22, weight: .bold)).tracking(-0.3)
                }
                .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 8)

                StepProgressBar(totalSteps: 4, currentStep: 3).padding(.bottom, 12)

                // Mini Calendar
                VStack(spacing: 0) {
                    HStack {
                        Text("March 2026").font(.system(size: 16, weight: .bold))
                        Spacer()
                        HStack(spacing: 20) {
                            Button { } label: { Image(systemName: "chevron.left").foregroundColor(.cfBlue) }
                            Button { } label: { Image(systemName: "chevron.right").foregroundColor(.cfBlue) }
                        }
                    }
                    .padding(.horizontal, 16).padding(.vertical, 12)

                    // Day headers
                    HStack {
                        ForEach(["S","M","T","W","T","F","S"], id: \.self) { d in
                            Text(d).font(.system(size: 11)).foregroundColor(.cfLabel3).frame(maxWidth: .infinity)
                        }
                    }
                    .padding(.horizontal, 8)

                    // Days grid
                    let days: [(Int, Bool, Bool)] = [
                        (1,false,true),(2,false,true),(3,false,true),(4,true,false),(5,false,false),(6,false,false),(7,false,false),
                        (8,false,false),(9,false,false),(10,false,true),(11,false,false),(12,false,false),(13,false,false),(14,false,false)
                    ]
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 4) {
                        ForEach(days, id: \.0) { day, isToday, isPast in
                            let isSelected = Calendar.current.component(.day, from: bookingState.selectedDate) == day
                            Button {
                                if !isPast {
                                    var comps = Calendar.current.dateComponents([.year,.month], from: Date())
                                    comps.day = day
                                    if let d = Calendar.current.date(from: comps) {
                                        bookingState.selectedDate = d
                                    }
                                }
                            } label: {
                                Text("\(day)")
                                    .font(.system(size: 14, weight: isSelected || isToday ? .bold : .regular))
                                    .foregroundColor(
                                        isPast ? .cfLabel3 :
                                        isSelected ? .white :
                                        isToday ? .cfBlue : .primary
                                    )
                                    .frame(width: 34, height: 34)
                                    .background(
                                        isSelected ? Color.cfBlue :
                                        isToday ? Color.cfBlue.opacity(0.1) : Color.clear
                                    )
                                    .clipShape(Circle())
                            }
                        }
                    }
                    .padding(.horizontal, 8).padding(.bottom, 12)
                }
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                .padding(.bottom, 10)

                // Time slots
                SectionHeader(title: "Available Slots – Mar 10")

                LazyVGrid(columns: columns, spacing: 8) {
                    ForEach(timeSlots, id: \.self) { slot in
                        let isSelected = bookingState.selectedTimeSlot == slot
                        let isBooked = bookedSlots.contains(slot)
                        Button {
                            if !isBooked { bookingState.selectedTimeSlot = slot }
                        } label: {
                            Text(slot)
                                .font(.system(size: 14, weight: isSelected ? .semibold : .regular))
                                .foregroundColor(isBooked ? .cfLabel3 : (isSelected ? .white : .primary))
                                .strikethrough(isBooked)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(isSelected ? Color.cfBlue : Color.cfCard)
                                .cornerRadius(10)
                        }
                        .disabled(isBooked)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 16)

                CFPrimaryButton(
                    title: "Continue",
                    disabled: bookingState.selectedTimeSlot == nil
                ) {
                    if bookingState.selectedTimeSlot != nil { navigateNext = true }
                }
                .padding(.bottom, 40)
            }
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationTitle("New Appointment")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $navigateNext) {
            BookingStep4View(bookingState: bookingState)
        }
    }
}

<<<<<<< HEAD
// MARK: - Booking Step 4: Confirm
=======
//  Booking Step 4: Confirm
>>>>>>> 7a6bda1380034fd0d7c281f3981b8179447380e4
struct BookingStep4View: View {
    @ObservedObject var bookingState: BookingState
    @State private var navigateToSuccess = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Step 4 of 4").font(.system(size: 13)).foregroundColor(.cfLabel3)
                    Text("Confirm Booking").font(.system(size: 22, weight: .bold)).tracking(-0.3)
                }
                .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 8)

                StepProgressBar(totalSteps: 4, currentStep: 4).padding(.bottom, 12)

                // Summary card
                VStack(alignment: .leading, spacing: 0) {
                    Text("BOOKING SUMMARY")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.cfLabel3)
                        .tracking(1)
                        .padding(.horizontal, 16)
                        .padding(.top, 16)
                        .padding(.bottom, 12)

                    // Doctor
                    HStack(spacing: 12) {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.cfBlue.opacity(0.08))
                            .frame(width: 50, height: 50)
                            .overlay(Text(bookingState.selectedDoctor?.emoji ?? "👨‍⚕️").font(.system(size: 26)))
                        VStack(alignment: .leading, spacing: 2) {
                            Text(bookingState.selectedDoctor?.name ?? "Dr. Nimal Perera").font(.system(size: 17, weight: .semibold))
                            Text(bookingState.selectedDepartment?.name ?? "Cardiology").font(.system(size: 13)).foregroundColor(.cfLabel3)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 14)

                    Divider().padding(.horizontal, 16)

                    // Details
                    VStack(spacing: 12) {
                        BookingSummaryRow(label: "Department", value: bookingState.selectedDepartment?.name ?? "Cardiology")
                        BookingSummaryRow(label: "Date", value: formattedDate(bookingState.selectedDate))
                        BookingSummaryRow(label: "Time", value: bookingState.selectedTimeSlot ?? "10:30 AM")
                        BookingSummaryRow(label: "Location", value: "Room 204, Floor 2")
                        Divider()
                        BookingSummaryRow(label: "Consultation Fee", value: "LKR 2,500", valueFont: .system(size: 17, weight: .bold))
                    }
                    .padding(16)
                }
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                .padding(.bottom, 10)

                // Reason
                VStack(alignment: .leading, spacing: 8) {
                    Text("Reason for Visit")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.cfLabel2)
                    TextField("Optional – describe your symptoms…", text: $bookingState.visitReason, axis: .vertical)
                        .font(.system(size: 15))
                        .padding(14)
                        .background(Color.cfCard)
                        .cornerRadius(12)
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.cfSep, lineWidth: 0.5))
                        .lineLimit(3, reservesSpace: true)
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 10)

                CFPrimaryButton(title: "Confirm Appointment ✓", color: .cfGreen) {
                    navigateToSuccess = true
                }

                CFSecondaryButton(title: "Cancel") {
                    // Handle cancel
                }
                .padding(.bottom, 40)
            }
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationTitle("New Appointment")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $navigateToSuccess) {
            AppointmentConfirmedView()
        }
    }

    private func formattedDate(_ date: Date) -> String {
        let fmt = DateFormatter()
        fmt.dateFormat = "EEE, dd MMM yyyy"
        return fmt.string(from: date)
    }
}

struct BookingSummaryRow: View {
    let label: String; let value: String
    var valueFont: Font = .system(size: 15)
    var body: some View {
        HStack {
            Text(label).font(.system(size: 15)).foregroundColor(.cfLabel3)
            Spacer()
            Text(value).font(valueFont)
        }
    }
}

<<<<<<< HEAD
// MARK: - Appointment Confirmed
=======
//  Appointment Confirmed
>>>>>>> 7a6bda1380034fd0d7c281f3981b8179447380e4
struct AppointmentConfirmedView: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            ZStack {
                Circle()
                    .fill(Color.cfGreen)
                    .frame(width: 90, height: 90)
                    .shadow(color: .cfGreen.opacity(0.4), radius: 16, x: 0, y: 8)
                Image(systemName: "checkmark")
                    .font(.system(size: 44, weight: .bold))
                    .foregroundColor(.white)
            }

            Text("Appointment Confirmed!")
                .font(.system(size: 28, weight: .heavy))
                .tracking(-0.5)
                .multilineTextAlignment(.center)

            Text("Your appointment has been booked successfully.\nYou'll receive a reminder 2 hours before.")
                .font(.system(size: 15))
                .foregroundColor(.cfLabel2)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)

            // Details
            VStack(spacing: 12) {
                ConfirmRow(emoji: "👨‍⚕️", label: "Doctor", value: "Dr. Nimal Perera")
                ConfirmRow(emoji: "📅", label: "Date & Time", value: "Tue, 10 Mar · 10:30 AM")
                ConfirmRow(emoji: "📍", label: "Location", value: "Room 204, Floor 2")
                ConfirmRow(emoji: "🎟️", label: "Token", value: "C-12")
            }
            .padding(16)
            .background(Color.cfCard)
            .cornerRadius(16)
            .padding(.horizontal, 24)

            Spacer()

            HStack(spacing: 12) {
                Button("View Appointments") { dismiss() }
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.cfBlue)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.cfFill)
                    .cornerRadius(14)

                Button("Back to Home") { dismiss() }
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.cfBlue)
                    .cornerRadius(14)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 40)
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationBarBackButtonHidden()
    }
}

struct ConfirmRow: View {
    let emoji: String; let label: String; let value: String
    var body: some View {
        HStack(spacing: 12) {
            Text(emoji).font(.system(size: 20))
            Text(label).font(.system(size: 15)).foregroundColor(.cfLabel3)
            Spacer()
            Text(value).font(.system(size: 15, weight: .semibold))
        }
    }
}

#Preview { BookingStep1View() }
