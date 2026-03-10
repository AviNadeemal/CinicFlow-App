//
//  Untitled.swift
//  clinicflow
//
//  Created on 2026-03-04.
//

import SwiftUI

struct HealthRecordsView: View {
    @State private var selectedTab = "Past Visits"
    
    // Exact Color Palette
    let brandBlue = Color(red: 0.35, green: 0.67, blue: 0.96)
    let textDark = Color(red: 0.11, green: 0.14, blue: 0.25)
    let lightGrayBg = Color(red: 0.95, green: 0.96, blue: 0.97)
    let accentLightBlue = Color(red: 0.92, green: 0.96, blue: 1.0)

    var body: some View {
        VStack(spacing: 0) {
            // MARK: - Header
            HStack {
                Button(action: {}) {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                        Text("Back")
                    }
                    .foregroundColor(brandBlue)
                }
                Spacer()
                Text("Clinic Flow")
                    .font(.headline)
                    .foregroundColor(textDark)
                Spacer()
                Image(systemName: "magnifyingglass")
                    .foregroundColor(textDark)
            }
            .padding()

            // MARK: - Progress Bar (Step 3)
            HStack(spacing: 8) {
                ForEach(0..<4) { index in
                    Capsule()
                        .fill(index < 3 ? brandBlue : Color.gray.opacity(0.2))
                        .frame(height: 6)
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 20)

            // MARK: - Navigation Tabs
            HStack(spacing: 0) {
                TabButton(title: "Past Visits", isSelected: selectedTab == "Past Visits") { selectedTab = "Past Visits" }
                TabButton(title: "Upcoming", isSelected: selectedTab == "Upcoming") { selectedTab = "Upcoming" }
            }
            .padding(4)
            .background(lightGrayBg)
            .cornerRadius(12)
            .padding(.horizontal)

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Health Records")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(textDark)
                        Text("Access and download your visit summaries.")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    .padding(.top, 10)

                    // Recent History Section
                    RecordSection(title: "Recent History", records: [
                        RecordData(date: "Oct 24, 2024", clinic: "Cardiology Clinic", desc: "Routine cardiac stress test and general consultation.", icon: "heart.fill"),
                        RecordData(date: "Sep 12, 2024", clinic: "General Medicine", desc: "Annual physical examination and blood work results.", icon: "pills.fill")
                    ])

                    // 2023 Records Section
                    RecordSection(title: "2023 Records", records: [
                        RecordData(date: "Dec 05, 2023", clinic: "Dermatology", desc: "Skin cancer screening and mole assessment.", icon: "face.smiling"),
                        RecordData(date: "Aug 18, 2023", clinic: "Ophthalmology", desc: "Vision correction follow-up and prescription update.", icon: "eye.fill")
                    ])

                    // Sync Information Box
                    VStack(spacing: 12) {
                        Image(systemName: "archivebox.fill")
                            .font(.largeTitle)
                            .foregroundColor(brandBlue)
                        
                        Text("All historical records from Clinic Flow partners are synced automatically to your account.")
                            .font(.caption)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.gray)
                            .padding(.horizontal, 40)
                        
                        Button("Request Older Records") { }
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundColor(brandBlue)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 30)
                    .background(accentLightBlue.opacity(0.5))
                    .cornerRadius(20)
                }
                .padding(.horizontal)
                .padding(.bottom, 100)
            }
            .overlay(
                // MARK: - Finish Button
                VStack {
                    Spacer()
                    Button(action: { /* Handle Finish */ }) {
                        Text("Finish Registration")
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(brandBlue)
                            .foregroundColor(.white)
                            .cornerRadius(16)
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                    .background(Color.white.mask(LinearGradient(gradient: Gradient(colors: [.clear, .white, .white]), startPoint: .top, endPoint: .bottom)))
                }, alignment: .bottom
            )
        }
        .background(Color.white.ignoresSafeArea())
    }
}

// MARK: - Supporting Views

struct RecordData {
    let date, clinic, desc, icon: String
}

struct RecordSection: View {
    let title: String
    let records: [RecordData]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(title)
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.gray)
                Rectangle().fill(Color.gray.opacity(0.2)).frame(height: 1)
            }
            
            ForEach(records, id: \.clinic) { record in
                VStack(alignment: .leading, spacing: 12) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(record.date)
                                .font(.caption2)
                                .fontWeight(.bold)
                                .foregroundColor(Color.blue.opacity(0.6))
                            Text(record.clinic)
                                .font(.headline)
                                .foregroundColor(Color(red: 0.11, green: 0.14, blue: 0.25))
                            Text(record.desc)
                                .font(.caption)
                                .foregroundColor(.gray)
                                .lineLimit(2)
                        }
                        Spacer()
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.blue.opacity(0.05))
                                .frame(width: 44, height: 44)
                            Image(systemName: record.icon)
                                .foregroundColor(Color.blue.opacity(0.4))
                        }
                    }
                    
                    Button(action: {}) {
                        HStack {
                            Image(systemName: "arrow.down.doc.fill")
                            Text("Download Summary")
                                .fontWeight(.semibold)
                        }
                        .font(.subheadline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(Color(red: 0.35, green: 0.67, blue: 0.96))
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(20)
                .shadow(color: Color.black.opacity(0.03), radius: 10, x: 0, y: 5)
            }
        }
    }
}

struct TabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(isSelected ? Color.white : Color.clear)
                .foregroundColor(isSelected ? .black : .gray)
                .cornerRadius(10)
        }
    }
}

#Preview {
    HealthRecordsView()
}
