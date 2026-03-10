//
//  RegistrationViews.swift
//  clinicflow
//
//  Created on 2026-03-04.
//

import SwiftUI
import Combine // Required for AppState (ObservableObject) support

// MARK: - Registration Step 1: Personal Details
struct RegistrationStep1View: View {
    @EnvironmentObject var appState: AppState
    @State private var fullName = "ANS Nadeemal"
    @State private var dob = Date()
    @State private var gender = "Male"
    @State private var phone = "+94 77 123 4567"
    @State private var nicNumber = ""
    @State private var navigateNext = false
    @State private var showDatePicker = false

    let genders = ["Male", "Female", "Other", "Prefer not to say"]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // Header
                VStack(alignment: .leading, spacing: 2) {
                    Text("Step 1 of 3")
                        .font(.system(size: 13))
                        .foregroundColor(.cfLabel3)
                    Text("Personal Details")
                        .font(.system(size: 24, weight: .bold))
                        .tracking(-0.3)
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 8)

                StepProgressBar(totalSteps: 3, currentStep: 1)
                    .padding(.bottom, 16)

                // Avatar
                HStack {
                    Spacer()
                    ZStack(alignment: .bottomTrailing) {
                        Circle()
                            .fill(LinearGradient.cfPrimary)
                            .frame(width: 72, height: 72)
                            .overlay(
                                Text("J")
                                    .font(.system(size: 30, weight: .bold))
                                    .foregroundColor(.white)
                            )

                        Circle()
                            .fill(Color.cfBlue)
                            .frame(width: 24, height: 24)
                            .overlay(
                                Image(systemName: "pencil")
                                    .font(.system(size: 11, weight: .semibold))
                                    .foregroundColor(.white)
                            )
                            .overlay(Circle().stroke(Color.white, lineWidth: 2))
                    }
                    Spacer()
                }
                .padding(.vertical, 12)

                // Form fields
                VStack(spacing: 8) {
                    CFInputField(label: "Full Name", text: $fullName, placeholder: "Enter your full name")

                    // Date of Birth
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Date of Birth")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(.cfLabel2)
                            .padding(.horizontal, 16)
                        Button {
                            showDatePicker.toggle()
                        } label: {
                            HStack {
                                Text(formattedDate(dob))
                                    .font(.system(size: 17))
                                    .foregroundColor(.primary)
                                Spacer()
                                Image(systemName: "calendar")
                                    .foregroundColor(.cfBlue)
                            }
                            .padding(14)
                            .background(Color.cfCard)
                            .cornerRadius(10)
                            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.cfSep, lineWidth: 0.5))
                            .padding(.horizontal, 16)
                        }

                        if showDatePicker {
                            DatePicker("", selection: $dob, displayedComponents: .date)
                                .datePickerStyle(.wheel)
                                .labelsHidden()
                                .padding(.horizontal, 16)
                        }
                    }

                    // Gender Picker
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Gender")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(.cfLabel2)
                            .padding(.horizontal, 16)
                        Menu {
                            ForEach(genders, id: \.self) { g in
                                Button(g) { gender = g }
                            }
                        } label: {
                            HStack {
                                Text(gender)
                                    .font(.system(size: 17))
                                    .foregroundColor(.primary)
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .foregroundColor(.cfBlue)
                            }
                            .padding(14)
                            .background(Color.cfCard)
                            .cornerRadius(10)
                            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.cfSep, lineWidth: 0.5))
                            .padding(.horizontal, 16)
                        }
                    }

                    CFInputField(label: "Mobile Number", text: $phone, placeholder: "+XX XX XXX XXXX")
                    CFInputField(label: "National ID / Passport", text: $nicNumber, placeholder: "Enter NIC or Passport No.")
                }

                CFPrimaryButton(title: "Continue") {
                    navigateNext = true
                }
                .padding(.top, 20)
                .padding(.bottom, 40)
            }
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $navigateNext) {
            RegistrationStep2View()
        }
    }

    private func formattedDate(_ date: Date) -> String {
        let fmt = DateFormatter()
        fmt.dateFormat = "dd MMM yyyy"
        return fmt.string(from: date)
    }
}

// MARK: - Registration Step 2: Medical History
struct RegistrationStep2View: View {
    @State private var selectedConditions: Set<String> = ["Diabetes"]
    @State private var allergies = ""
    @State private var medications = ""
    @State private var bloodType = "A+"
    @State private var navigateNext = false

    let conditions = ["Diabetes", "Hypertension", "Asthma", "Heart Disease", "Arthritis", "Thyroid"]
    let bloodTypes = ["A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Step 2 of 3")
                        .font(.system(size: 13)).foregroundColor(.cfLabel3)
                    Text("Medical History")
                        .font(.system(size: 24, weight: .bold)).tracking(-0.3)
                }
                .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 8)

                StepProgressBar(totalSteps: 3, currentStep: 2)
                    .padding(.bottom, 12)

                // Chronic Conditions
                VStack(alignment: .leading, spacing: 10) {
                    Text("Chronic Conditions")
                        .font(.system(size: 17, weight: .semibold))
                        .padding(.horizontal, 16)

                    FlowLayout(spacing: 8, data: conditions) { condition in
                        Button {
                            if selectedConditions.contains(condition) {
                                selectedConditions.remove(condition)
                            } else {
                                selectedConditions.insert(condition)
                            }
                        } label: {
                            Text(selectedConditions.contains(condition) ? "✓ \(condition)" : condition)
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(selectedConditions.contains(condition) ? .cfBlue : .cfLabel2)
                                .padding(.horizontal, 14)
                                .padding(.vertical, 6)
                                .background(selectedConditions.contains(condition) ? Color.cfBlue.opacity(0.1) : Color.cfCard)
                                .cornerRadius(20)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(selectedConditions.contains(condition) ? Color.cfBlue : Color.cfSep, lineWidth: selectedConditions.contains(condition) ? 1.5 : 0.5)
                                )
                        }
                    }
                    .padding(.horizontal, 16)
                }
                .padding(.vertical, 12)
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                .padding(.bottom, 8)

                // Allergies
                VStack(alignment: .leading, spacing: 8) {
                    Text("Known Allergies")
                        .font(.system(size: 17, weight: .semibold))
                    TextField("e.g. Penicillin, Shellfish…", text: $allergies, axis: .vertical)
                        .font(.system(size: 15))
                        .padding(14)
                        .background(Color.cfFill)
                        .cornerRadius(10)
                        .lineLimit(3, reservesSpace: true)
                }
                .padding(16)
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                .padding(.bottom, 8)

                // Medications
                VStack(alignment: .leading, spacing: 8) {
                    Text("Current Medications")
                        .font(.system(size: 17, weight: .semibold))
                    TextField("List your medications…", text: $medications, axis: .vertical)
                        .font(.system(size: 15))
                        .padding(14)
                        .background(Color.cfFill)
                        .cornerRadius(10)
                        .lineLimit(3, reservesSpace: true)
                }
                .padding(16)
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                .padding(.bottom, 8)

                // Blood Type + Previous Surgeries
                VStack(spacing: 0) {
                    HStack {
                        Text("Blood Type").font(.system(size: 17))
                        Spacer()
                        Menu {
                            ForEach(bloodTypes, id: \.self) { bt in
                                Button(bt) { bloodType = bt }
                            }
                        } label: {
                            HStack(spacing: 4) {
                                Text(bloodType).font(.system(size: 17, weight: .semibold)).foregroundColor(.cfBlue)
                                Image(systemName: "chevron.down").font(.system(size: 13)).foregroundColor(.cfBlue)
                            }
                        }
                    }
                    .padding(.horizontal, 16).padding(.vertical, 14)
                    Divider().padding(.leading, 16)
                    CFNavRow(emoji: "🏥", emojiColor: .cfBlue, title: "Previous Surgeries", subtitle: "None recorded") {}
                }
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                .padding(.bottom, 8)

                CFPrimaryButton(title: "Continue") { navigateNext = true }
                    .padding(.top, 8)

                Button("Skip for now →") { navigateNext = true }
                    .font(.system(size: 15))
                    .foregroundColor(.cfLabel3)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 8)
                    .padding(.bottom, 40)
            }
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationTitle("").navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $navigateNext) { RegistrationStep3View() }
    }
}

// MARK: - Registration Step 3: Health Records
struct RegistrationStep3View: View {
    @EnvironmentObject var appState: AppState
    @State private var navigateToDashboard = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Step 3 of 3").font(.system(size: 13)).foregroundColor(.cfLabel3)
                    Text("Health Records").font(.system(size: 24, weight: .bold)).tracking(-0.3)
                }
                .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 8)

                StepProgressBar(totalSteps: 3, currentStep: 3).padding(.bottom, 12)

                Text("Upload your existing health documents (optional)")
                    .font(.system(size: 13))
                    .foregroundColor(.cfLabel3)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 8)

                // Upload area
                VStack(spacing: 10) {
                    Text("📋").font(.system(size: 40))
                    Text("Upload Documents").font(.system(size: 15, weight: .semibold))
                    Text("Lab reports, prescriptions, X-rays\nPDF, JPG, PNG up to 10MB")
                        .font(.system(size: 13))
                        .foregroundColor(.cfLabel3)
                        .multilineTextAlignment(.center)
                    Button("Browse Files") {}
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 8)
                        .background(Color.cfBlue)
                        .cornerRadius(10)
                }
                .frame(maxWidth: .infinity)
                .padding(20)
                .background(Color.cfCard)
                .cornerRadius(16)
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.cfSep, style: StrokeStyle(lineWidth: 2, dash: [6])))
                .padding(.horizontal, 16)
                .padding(.bottom, 10)

                // Documents list
                VStack(spacing: 0) {
                    HealthRecordRow(emoji: "🩺", title: "Last Visit Summary", subtitle: "General OPD · 12 Dec 2024", badge: ("Added", Color.cfGreen))
                    Divider().padding(.leading, 60)
                    HealthRecordRow(emoji: "🧪", title: "Blood Test Report", subtitle: "Lab · 10 Nov 2024", badge: ("PDF", Color.cfBlue))
                }
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                .padding(.bottom, 10)

                CFPrimaryButton(title: "Complete Registration ✓", color: .cfGreen) {
                    appState.isLoggedIn = true
                }
                .padding(.top, 8)
                .padding(.bottom, 40)
            }
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationTitle("").navigationBarTitleDisplayMode(.inline)
    }
}

struct HealthRecordRow: View {
    let emoji: String; let title: String; let subtitle: String; let badge: (String, Color)
    var body: some View {
        HStack(spacing: 12) {
            Text(emoji).font(.system(size: 24))
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.system(size: 17))
                Text(subtitle).font(.system(size: 13)).foregroundColor(.cfLabel3)
            }
            Spacer()
            CFBadge(text: badge.0, color: badge.1)
        }
        .padding(.horizontal, 16).padding(.vertical, 12)
    }
}

// MARK: - Flow Layout helper
struct FlowLayout<T: Hashable, Content: View>: View {
    let spacing: CGFloat
    let data: [T]
    let content: (T) -> Content

    var body: some View {
        _VariadicView.Tree(Layout(spacing: spacing)) {
            ForEach(data, id: \.self) { item in content(item) }
        }
    }

    struct Layout: _VariadicView_UnaryViewRoot {
        let spacing: CGFloat
        func body(children: _VariadicView.Children) -> some View {
            var width = CGFloat.zero
            var height = CGFloat.zero
            var lastHeight = CGFloat.zero
            let itemSpacing = spacing

            return GeometryReader { geo in
                ZStack(alignment: .topLeading) {
                    ForEach(Array(children.enumerated()), id: \.offset) { index, child in
                        child
                            .alignmentGuide(.leading) { d in
                                if (abs(width - d.width) > geo.size.width) {
                                    width = 0; height -= lastHeight + itemSpacing
                                }
                                let result = width
                                if index == children.count - 1 {
                                    width = 0
                                } else {
                                    width -= d.width + itemSpacing
                                }
                                return result
                            }
                            .alignmentGuide(.top) { d in
                                let result = height
                                if index == children.count - 1 {
                                    height = 0
                                }
                                lastHeight = d.height
                                return result
                            }
                    }
                }
            }
        }
    }
}

#Preview { RegistrationStep1View().environmentObject(AppState()) }
