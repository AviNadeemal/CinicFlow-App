//
//  NotificationsSettingsProfileViews.swift
//  clinicflow
//
//  Created on 2026-03-04.
//

import SwiftUI
import Combine

// MARK: - Notifications View
struct NotificationsView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Today") {
                    NotificationRow(
                        emoji: "🎟️",
                        emojiColor: .cfOrange,
                        title: "Your turn is approaching!",
                        message: "Token OPD-047 · 2 patients ahead. Please proceed to General OPD counter.",
                        time: "9:38 AM",
                        isUnread: true
                    )
                    NotificationRow(
                        emoji: "📅",
                        emojiColor: .cfBlue,
                        title: "Appointment Confirmed",
                        message: "Dr. Nimal Perera · Cardiology · 10 Mar 2026 at 10:30 AM",
                        time: "8:15 AM",
                        isUnread: true
                    )
                }

                Section("Yesterday") {
                    NotificationRow(
                        emoji: "✅",
                        emojiColor: .cfGreen,
                        title: "Payment Received",
                        message: "LKR 6,390 paid successfully · Ref: #TXN-7821",
                        time: "3 Mar",
                        isUnread: false
                    )
                    NotificationRow(
                        emoji: "🧪",
                        emojiColor: .cfPurple,
                        title: "Lab Results Ready",
                        message: "Your blood test results are now available to view.",
                        time: "3 Mar",
                        isUnread: false
                    )
                    NotificationRow(
                        emoji: "💊",
                        emojiColor: .cfGreen,
                        title: "Prescription Ready",
                        message: "Your prescription is ready for pickup at Pharmacy Counter 2.",
                        time: "3 Mar",
                        isUnread: false
                    )
                }

                Section("This Week") {
                    NotificationRow(
                        emoji: "🗺️",
                        emojiColor: .cfTeal,
                        title: "Navigation Tip",
                        message: "Room 204 (Cardiology) is on Floor 2, turn left from the elevator.",
                        time: "2 Mar",
                        isUnread: false
                    )
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Notifications")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Mark All Read") {}
                        .font(.system(size: 15))
                        .foregroundColor(.cfBlue)
                }
            }
        }
    }
}

struct NotificationRow: View {
    let emoji: String; let emojiColor: Color
    let title: String; let message: String; let time: String
    let isUnread: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Circle()
                .fill(isUnread ? Color.cfBlue : Color.clear)
                .frame(width: 8, height: 8)
                .padding(.top, 6)

            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(emojiColor.opacity(0.12))
                    .frame(width: 44, height: 44)
                Text(emoji).font(.system(size: 22))
            }

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(title)
                        .font(.system(size: 15, weight: isUnread ? .semibold : .regular))
                    Spacer()
                    Text(time)
                        .font(.system(size: 12))
                        .foregroundColor(.cfLabel3)
                }
                Text(message)
                    .font(.system(size: 13))
                    .foregroundColor(.cfLabel3)
                    .lineLimit(2)
            }
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Settings View
struct SettingsView: View {
    @State private var queueAlerts = true
    @State private var appointmentReminders = true
    @State private var labResults = true
    @State private var paymentNotifs = true
    @State private var darkMode = false
    @State private var voiceOver = true
    @State private var faceID = true
    @State private var textSize = "Large"
    @State private var language = "English"

    var body: some View {
        List {
            Section("Notifications") {
                CFToggleRow(emoji: "🔔", emojiColor: .cfBlue, title: "Queue Alerts", subtitle: "Notify when 2 ahead", isOn: $queueAlerts)
                CFToggleRow(emoji: "📅", emojiColor: .cfOrange, title: "Appointment Reminders", subtitle: "1 day and 2 hrs before", isOn: $appointmentReminders)
                CFToggleRow(emoji: "🧪", emojiColor: .cfPurple, title: "Lab Results", subtitle: nil, isOn: $labResults)
                CFToggleRow(emoji: "💳", emojiColor: .cfGreen, title: "Payment Notifications", subtitle: nil, isOn: $paymentNotifs)
            }
            .listRowInsets(EdgeInsets(top: 4, leading: 0, bottom: 4, trailing: 16))
            .listRowSeparator(.hidden)

            Section("Accessibility") {
                HStack {
                    CFIconCircle(emoji: "🔤", color: .cfTeal)
                    Text("Text Size").font(.system(size: 17))
                    Spacer()
                    Menu {
                        Button("Small") { textSize = "Small" }
                        Button("Medium") { textSize = "Medium" }
                        Button("Large") { textSize = "Large" }
                        Button("Extra Large") { textSize = "Extra Large" }
                    } label: {
                        HStack(spacing: 4) {
                            Text(textSize).foregroundColor(.cfLabel3).font(.system(size: 15))
                            Image(systemName: "chevron.up.chevron.down").foregroundColor(.cfSep).font(.system(size: 12))
                        }
                    }
                }
                CFToggleRow(emoji: "🌙", emojiColor: .cfPurple, title: "Dark Mode", subtitle: nil, isOn: $darkMode)
                CFToggleRow(emoji: "🔊", emojiColor: .cfRed, title: "VoiceOver Support", subtitle: nil, isOn: $voiceOver)

                HStack {
                    CFIconCircle(emoji: "🌐", color: .cfTeal)
                    Text("Language").font(.system(size: 17))
                    Spacer()
                    Menu {
                        Button("English") { language = "English" }
                        Button("සිංහල") { language = "සිංහල" }
                        Button("தமிழ்") { language = "தமிழ்" }
                    } label: {
                        HStack(spacing: 4) {
                            Text(language).foregroundColor(.cfLabel3).font(.system(size: 15))
                            Image(systemName: "chevron.up.chevron.down").foregroundColor(.cfSep).font(.system(size: 12))
                        }
                    }
                }
            }
            .listRowInsets(EdgeInsets(top: 4, leading: 0, bottom: 4, trailing: 16))
            .listRowSeparator(.hidden)

            Section("Privacy & Security") {
                CFToggleRow(emoji: "🔐", emojiColor: .cfBlue, title: "Face ID / Touch ID", subtitle: nil, isOn: $faceID)
                CFNavRow(emoji: "🗂️", emojiColor: .cfOrange, title: "Health Data Sharing", subtitle: "Manage what is shared") {}
                CFNavRow(emoji: "🛡️", emojiColor: .cfBlue, title: "Privacy Policy") {}
                CFNavRow(emoji: "📄", emojiColor: .cfBlue, title: "Terms of Service") {}
            }
            .listRowInsets(EdgeInsets(top: 4, leading: 0, bottom: 4, trailing: 16))
            .listRowSeparator(.hidden)

            Section("Support") {
                CFNavRow(emoji: "❓", emojiColor: .cfTeal, title: "Help Center") {}
                CFNavRow(emoji: "💬", emojiColor: .cfGreen, title: "Contact Support") {}
                CFNavRow(emoji: "⭐", emojiColor: .cfOrange, title: "Rate the App") {}
            }
            .listRowInsets(EdgeInsets(top: 4, leading: 0, bottom: 4, trailing: 16))
            .listRowSeparator(.hidden)

            Section {
                HStack {
                    Spacer()
                    VStack(spacing: 4) {
                        Text("Clinic Flow v1.0.0")
                            .font(.system(size: 13))
                            .foregroundColor(.cfLabel3)
                        Text("© 2026 NIBM. All rights reserved.")
                            .font(.system(size: 11))
                            .foregroundColor(.cfLabel3)
                    }
                    Spacer()
                }
                .listRowBackground(Color.clear)
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Profile View
struct ProfileView: View {
    @EnvironmentObject var appState: AppState
    
    @State private var navigateToPersonalInfo = false
    @State private var navigateToMedicalHistory = false
    @State private var navigateToHealthRecords = false
    @State private var navigateToSettings = false
    @State private var navigateToPayment = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    // Profile header
                    ZStack(alignment: .topTrailing) {
                        LinearGradient.cfPrimary
                            .frame(height: 180)

                        Button("Edit ✏️") {}
                            .font(.system(size: 15, weight: .medium))
                            .foregroundColor(.white)
                            .padding(.top, 16)
                            .padding(.trailing, 20)

                        VStack(spacing: 10) {
                            ZStack(alignment: .bottomTrailing) {
                                Circle()
                                    .fill(Color.white)
                                    .frame(width: 72, height: 72)
                                    .overlay(
                                        Text("J")
                                            .font(.system(size: 30, weight: .bold))
                                            .foregroundColor(.cfBlue)
                                    )
                                    .overlay(Circle().stroke(Color.white.opacity(0.5), lineWidth: 3))

                                Circle()
                                    .fill(Color.cfBlue)
                                    .frame(width: 22, height: 22)
                                    .overlay(
                                        Image(systemName: "camera.fill")
                                            .font(.system(size: 10))
                                            .foregroundColor(.white)
                                    )
                                    .overlay(Circle().stroke(Color.white, lineWidth: 2))
                            }
                            Text("ANS Nadeemal")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.white)
                            Text("Patient ID: CF-20260001")
                                .font(.system(size: 13))
                                .foregroundColor(.white.opacity(0.8))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 24)
                    }

                    // Quick stats
                    HStack(spacing: 0) {
                        ProfileStatBox(value: "8", label: "Visits", color: .cfBlue)
                        Divider().frame(height: 50)
                        ProfileStatBox(value: "A+", label: "Blood Type", color: .cfGreen)
                        Divider().frame(height: 50)
                        ProfileStatBox(value: "3", label: "Reports", color: .cfOrange)
                    }
                    .background(Color.cfCard)
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 4)
                    .padding(.horizontal, 24)
                    .offset(y: -20)
                    .padding(.bottom, -20)

                    // Menu items
                    VStack(spacing: 0) {
                        CFNavRow(emoji: "👤", emojiColor: .cfBlue, title: "Personal Information") {
                            navigateToPersonalInfo = true
                        }
                        Divider().padding(.leading, 60)
                        
                        CFNavRow(emoji: "❤️", emojiColor: .cfRed, title: "Medical History") {
                            navigateToMedicalHistory = true
                        }
                        Divider().padding(.leading, 60)
                        
                        CFNavRow(emoji: "📋", emojiColor: .cfPurple, title: "Health Records") {
                            navigateToHealthRecords = true
                        }
                        Divider().padding(.leading, 60)
                        
                        CFNavRow(emoji: "💳", emojiColor: .cfGreen, title: "Payment Methods") {
                            navigateToPayment = true
                        }
                        Divider().padding(.leading, 60)
                        
                        CFNavRow(emoji: "⚙️", emojiColor: .cfOrange, title: "Settings") {
                            navigateToSettings = true
                        }
                    }
                    .background(Color.cfCard)
                    .cornerRadius(16)
                    .padding(.horizontal, 16)
                    .padding(.top, 30)
                    .padding(.bottom, 10)

                    // Sign out
                    Button {
                        appState.isLoggedIn = false
                    } label: {
                        HStack(spacing: 12) {
                            CFIconCircle(emoji: "🚪", color: .cfRed)
                            Text("Sign Out")
                                .font(.system(size: 17))
                                .foregroundColor(.cfRed)
                            Spacer()
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    }
                    .background(Color.cfCard)
                    .cornerRadius(16)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 40)
                }
            }
            .background(Color.cfBg.ignoresSafeArea())
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(isPresented: $navigateToPersonalInfo) { PersonalInfoDetailView() }
            .navigationDestination(isPresented: $navigateToMedicalHistory) { MedicalHistoryDetailView() }
            .navigationDestination(isPresented: $navigateToHealthRecords) { HealthRecordsDetailView() }
            .navigationDestination(isPresented: $navigateToSettings) { SettingsView() }
            .navigationDestination(isPresented: $navigateToPayment) { PaymentReviewView() }
        }
    }
}

// MARK: - 1. PERSONAL INFORMATION SCREEN
struct PersonalInfoDetailView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                VStack(spacing: 10) {
                    Circle()
                        .fill(Color.white.opacity(0.25))
                        .frame(width: 72, height: 72)
                        .overlay(Text("J").font(.system(size: 30, weight: .bold)).foregroundColor(.white))
                        .overlay(Circle().stroke(Color.white.opacity(0.4), lineWidth: 3))
                    
                    Text("ANS Nadeemal").font(.system(size: 20, weight: .bold)).foregroundColor(.white)
                    Text("Patient ID: CF-20260001").font(.system(size: 13)).foregroundColor(.white.opacity(0.75))
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 28)
                .background(LinearGradient.cfPrimary)

                SectionHeader(title: "Basic Information")
                VStack(spacing: 0) {
                    ProfileFieldRow(label: "Full Name", value: "ANS Nadeemall")
                    Divider().padding(.leading, 16)
                    ProfileFieldRow(label: "Date of Birth", value: "15 January 1990")
                    Divider().padding(.leading, 16)
                    ProfileFieldRow(label: "Gender", value: "Male")
                    Divider().padding(.leading, 16)
                    ProfileFieldRow(label: "National ID (NIC)", value: "901234567V")
                }
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)

                SectionHeader(title: "Contact Details")
                VStack(spacing: 0) {
                    ProfileFieldRow(label: "Mobile", value: "+94 77 123 4567")
                    Divider().padding(.leading, 16)
                    ProfileFieldRow(label: "Email", value: "ans@email.com")
                }
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                
                CFPrimaryButton(title: "Save Changes") { }
                    .padding(.top, 24)
                    .padding(.bottom, 40)
            }
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationTitle("Personal Info")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - 2. MEDICAL HISTORY SCREEN (Fixed Alignment)
struct MedicalHistoryDetailView: View {
    let conditions = ["Diabetes Type 2", "Hypertension", "Asthma", "Heart Disease"]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // Quick Stats Bar
                HStack(spacing: 8) {
                    MiniStatBox(val: "A+", label: "Blood Type", color: .cfGreen)
                    MiniStatBox(val: "72", label: "Resting HR", color: .cfBlue)
                    MiniStatBox(val: "175", label: "Height cm", color: .cfOrange)
                    MiniStatBox(val: "78", label: "Weight kg", color: .cfPurple)
                }
                .padding(.horizontal, 16)
                .padding(.top, 16)

                SectionHeader(title: "Chronic Conditions")
                
                // Alignment fix: Ensuring FlowLayout maintains leading edge
                FlowLayout(spacing: 8, data: conditions) { condition in
                    Text(condition == "Diabetes Type 2" ? "✓ \(condition)" : condition)
                        .font(.system(size: 13, weight: .medium))
                        .padding(.horizontal, 14)
                        .padding(.vertical, 6)
                        .background(condition == "Diabetes Type 2" ? Color.cfBlue.opacity(0.1) : Color.cfFill)
                        .foregroundColor(condition == "Diabetes Type 2" ? .cfBlue : .cfLabel3)
                        .cornerRadius(20)
                        .overlay(RoundedRectangle(cornerRadius: 20).stroke(condition == "Diabetes Type 2" ? Color.cfBlue : Color.clear, lineWidth: 1.5))
                }
                .padding(.horizontal, 16)

                SectionHeader(title: "Allergies")
                VStack(spacing: 0) {
                    MedicalRow(emoji: "💊", color: .cfRed, title: "Penicillin", sub: "Drug allergy · Severe", badge: "High", badgeColor: .cfRed)
                    Divider().padding(.leading, 60)
                    MedicalRow(emoji: "🦐", color: .cfOrange, title: "Shellfish", sub: "Food allergy · Moderate", badge: "Med", badgeColor: .cfOrange)
                }
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)

                CFPrimaryButton(title: "Save Medical History") { }
                    .padding(.top, 24)
                    .padding(.bottom, 40)
            }
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationTitle("Medical History")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - 3. HEALTH RECORDS SCREEN
struct HealthRecordsDetailView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                VStack(spacing: 8) {
                    Text("📤").font(.system(size: 32))
                    Text("Upload a Document").font(.system(size: 15, weight: .semibold))
                    Text("Lab reports, prescriptions, X-rays\nPDF, JPG, PNG · Max 10 MB")
                        .font(.system(size: 12)).foregroundColor(.cfLabel3).multilineTextAlignment(.center)
                    Button("Browse Files") { }
                        .font(.system(size: 14, weight: .bold)).foregroundColor(.white)
                        .padding(.horizontal, 20).padding(.vertical, 8)
                        .background(Color.cfBlue).cornerRadius(10)
                }
                .frame(maxWidth: .infinity).padding(20)
                .background(Color.cfBlue.opacity(0.02))
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.cfSep, style: StrokeStyle(lineWidth: 2, dash: [5])))
                .padding(16)

                SectionHeader(title: "Recent Records")
                VStack(spacing: 0) {
                    RecordRow(emoji: "🩺", color: .cfGreen, title: "Visit Summary", sub: "General OPD · 4 Mar 2026", size: "0.3 MB")
                    Divider().padding(.leading, 60)
                    RecordRow(emoji: "🧪", color: .cfPurple, title: "Blood Panel Report", sub: "Laboratory · 3 Mar 2026", size: "1.2 MB")
                }
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                
                CFPrimaryButton(title: "Download All Records") { }
                    .padding(.top, 24)
                    .padding(.bottom, 40)
            }
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationTitle("Health Records")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - HELPER COMPONENTS

struct ProfileFieldRow: View {
    let label: String; let value: String
    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(label).font(.system(size: 12, weight: .medium)).foregroundColor(.cfLabel3)
            Text(value).font(.system(size: 16)).foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 16).padding(.vertical, 12)
    }
}

struct MiniStatBox: View {
    let val: String; let label: String; let color: Color
    var body: some View {
        VStack(spacing: 2) {
            Text(val).font(.system(size: 18, weight: .bold)).foregroundColor(color)
            Text(label).font(.system(size: 10)).foregroundColor(.cfLabel3)
        }
        .frame(maxWidth: .infinity).padding(.vertical, 10)
        .background(Color.cfCard).cornerRadius(12)
    }
}

struct MedicalRow: View {
    let emoji: String; let color: Color; let title: String; let sub: String; let badge: String; let badgeColor: Color
    var body: some View {
        HStack(spacing: 12) {
            CFIconCircle(emoji: emoji, color: color)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.system(size: 16, weight: .medium))
                Text(sub).font(.system(size: 12)).foregroundColor(.cfLabel3)
            }
            Spacer()
            CFBadge(text: badge, color: badgeColor)
        }
        .padding(16)
    }
}

struct RecordRow: View {
    let emoji: String; let color: Color; let title: String; let sub: String; let size: String
    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 12).fill(color.opacity(0.1)).frame(width: 44, height: 44)
                Text(emoji).font(.system(size: 22))
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.system(size: 16, weight: .medium))
                Text(sub).font(.system(size: 12)).foregroundColor(.cfLabel3)
            }
            Spacer()
            Text(size).font(.system(size: 11)).foregroundColor(.cfLabel3)
        }
        .padding(16)
    }
}

struct ProfileStatBox: View {
    let value: String; let label: String; let color: Color
    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.system(size: 22, weight: .heavy))
                .foregroundColor(color)
            Text(label)
                .font(.system(size: 11))
                .foregroundColor(.cfLabel3)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
    }
}

#Preview { NotificationsView() }
#Preview { ProfileView().environmentObject(AppState()) }
