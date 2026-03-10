//
//  MainTabAndHomeViews.swift
//  clinicflow
//
//  Created on 2026-03-04.
//

// MainTabView.swift + HomeView.swift
// Clinic Flow – Tab Navigation & Home Dashboard

import SwiftUI

// MARK: - Main Tab View
struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)

            NotificationsView()
                .tabItem {
                    Label("Alerts", systemImage: "bell.fill")
                }
                .badge(2)
                .tag(1)

            QueueStatusView()
                .tabItem {
                    Label("Queue", systemImage: "checklist")
                }
                .tag(2)

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.circle.fill")
                }
                .tag(3)
        }
        .tint(.cfBlue)
    }
}

// MARK: - Home Dashboard
struct HomeView: View {
    @State private var navigateToMap = false
    @State private var navigateToQueue = false
    @State private var navigateToAppointments = false
    @State private var navigateToBooking = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    // Greeting hero card
                    GreetingCard(onBookAppointment: { navigateToBooking = true })
                        .padding(.horizontal, 16)
                        .padding(.top, 8)
                        .padding(.bottom, 8)

                    // Active queue token
                    ActiveQueueBanner()
                        .padding(.horizontal, 16)
                        .padding(.bottom, 10)

                    // Quick actions
                    SectionHeader(title: "Quick Actions")
                    QuickActionsGrid(
                        onMap: { navigateToMap = true },
                        onQueue: { navigateToQueue = true },
                        onAppointments: { navigateToAppointments = true }
                    )
                    .padding(.horizontal, 16)
                    .padding(.bottom, 10)

                    // Visit progress
                    SectionHeader(title: "Today's Visit Progress")
                    VisitProgressCard()
                        .padding(.horizontal, 16)
                        .padding(.bottom, 24)
                }
            }
            .background(Color.cfBg.ignoresSafeArea())
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { navigateToBooking = true } label: {
                        Label("Book", systemImage: "plus.circle.fill")
                            .font(.system(size: 17))
                    }
                }
            }
            .navigationDestination(isPresented: $navigateToMap) { ClinicMapView() }
            .navigationDestination(isPresented: $navigateToQueue) { QueueStatusView() }
            .navigationDestination(isPresented: $navigateToAppointments) { AppointmentDetailsView() }
            .navigationDestination(isPresented: $navigateToBooking) { BookingStep1View() }
        }
    }
}

// MARK: - Greeting Card
struct GreetingCard: View {
    let onBookAppointment: () -> Void

    var body: some View {
        ZStack {
            LinearGradient.cfPrimary
            Circle()
                .fill(Color.white.opacity(0.06))
                .frame(width: 160, height: 160)
                .offset(x: 100, y: -50)

            VStack(alignment: .leading, spacing: 6) {
                Text("Good Morning 👋")
                    .font(.system(size: 13))
                    .foregroundColor(.white.opacity(0.8))
                Text("John Doe")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(.white)
                    .tracking(-0.3)

                // Next appointment
                VStack(alignment: .leading, spacing: 4) {
                    Text("Your next appointment")
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.75))
                    Text("Cardiology · Today 2:30 PM")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.white)
                }
                .padding(12)
                .background(Color.white.opacity(0.15))
                .cornerRadius(12)
                .padding(.top, 6)
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .cornerRadius(20)
    }
}

// MARK: - Active Queue Banner
struct ActiveQueueBanner: View {
    var body: some View {
        HStack(spacing: 12) {
            Text("🎟️").font(.system(size: 32))
            VStack(alignment: .leading, spacing: 2) {
                Text("Active Queue Token")
                    .font(.system(size: 13))
                    .foregroundColor(.cfLabel3)
                Text("OPD-047")
                    .font(.system(size: 22, weight: .heavy))
                    .foregroundColor(.cfOrange)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 4) {
                Text("~18 min")
                    .font(.system(size: 13))
                    .foregroundColor(.cfLabel3)
                CFBadge(text: "5 ahead", color: .cfOrange)
            }
        }
        .padding(14)
        .background(Color.cfOrange.opacity(0.08))
        .cornerRadius(16)
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.cfOrange.opacity(0.2), lineWidth: 1))
    }
}

// MARK: - Quick Actions Grid
struct QuickActionsGrid: View {
    let onMap: () -> Void
    let onQueue: () -> Void
    let onAppointments: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            QuickActionCard(emoji: "🗺️", title: "Map", action: onMap)
            QuickActionCard(emoji: "🎟️", title: "Queue", action: onQueue)
            QuickActionCard(emoji: "📅", title: "Appointments", action: onAppointments)
        }
    }
}

struct QuickActionCard: View {
    let emoji: String; let title: String; let action: () -> Void
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Text(emoji).font(.system(size: 28))
                Text(title)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(Color.cfCard)
            .cornerRadius(14)
            .shadow(color: .black.opacity(0.04), radius: 4, x: 0, y: 2)
        }
    }
}

// MARK: - Visit Progress Card
struct VisitProgressCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 0) {
                TimelineItem(title: "Registration", subtitle: "Completed · 9:00 AM", status: .done, isLast: false)
                TimelineItem(title: "Consultation", subtitle: "OPD-047 · In Progress", status: .active, isLast: false)
                TimelineItem(title: "Lab Tests", subtitle: "Pending", status: .pending, isLast: false)
                TimelineItem(title: "Pharmacy", subtitle: "Pending", status: .pending, isLast: true)
            }
            .padding(16)
        }
        .background(Color.cfCard)
        .cornerRadius(16)
    }
}

#Preview { MainTabView().environmentObject(AppState()) }
