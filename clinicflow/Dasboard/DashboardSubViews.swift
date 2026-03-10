//
//  DashboardSubViews.swift
//  clinicflow
//
//  Created on 2026-03-04.
//

import SwiftUI
import MapKit
import Combine

// MARK: - Clinic Map View
struct ClinicMapView: View {
    @State private var selectedFloor = 0
    @State private var selectedRoom: (name: String, rect: CGRect)? = nil
    
    let floors = ["Ground", "Floor 1", "Floor 2"]

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("Floor", selection: $selectedFloor) {
                    ForEach(0..<floors.count, id: \.self) { i in
                        Text(floors[i]).tag(i)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .onChange(of: selectedFloor) { _ in
                    selectedRoom = nil
                }

                ClinicFloorPlanView(floor: selectedFloor, selectedRoom: $selectedRoom)
                    .frame(maxWidth: .infinity)
                    .frame(height: 360)
                    .background(Color.cfCard)
                    .cornerRadius(20)
                    .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 5)
                    .padding(.horizontal, 16)

                HStack(spacing: 20) {
                    LegendItem(color: .cfBlue, label: "Start Point")
                    LegendItem(color: .cfGreen, label: "Destination")
                    HStack(spacing: 6) {
                        Capsule()
                            .fill(Color.cfBlue.opacity(0.3))
                            .frame(width: 20, height: 4)
                        Text("Route")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.cfLabel3)
                    }
                }
                .padding(.vertical, 12)

                VStack(spacing: 0) {
                    HStack(alignment: .top, spacing: 16) {
                        ZStack {
                            Circle()
                                .fill(Color.cfBlue.opacity(0.1))
                                .frame(width: 44, height: 44)
                            Text("🧭").font(.system(size: 22))
                        }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(selectedRoom == nil ? "Select a destination" : "Navigate to \(selectedRoom!.name)")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.primary)
                            
                            Text(getDirectionsText())
                                .font(.system(size: 14))
                                .foregroundColor(.cfLabel3)
                                .fixedSize(horizontal: false, vertical: true)
                                .lineSpacing(2)
                        }
                        Spacer()
                    }
                    
                    if selectedRoom != nil {
                        Button {
                            // Start action
                        } label: {
                            Text("Start Navigation")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(Color.cfBlue)
                                .cornerRadius(12)
                        }
                        .padding(.top, 16)
                    }
                }
                .padding(18)
                .background(Color.cfCard)
                .cornerRadius(20)
                .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 4)
                .padding(.horizontal, 16)

                Spacer()
            }
            .background(Color.cfBg.ignoresSafeArea())
            .navigationTitle("Clinic Wayfinding")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private func getDirectionsText() -> String {
        guard let room = selectedRoom else { return "Tap a room on the floor plan above to see your customized route." }
        let startPoint = selectedFloor == 0 ? "the main entrance" : "the staircase"
        let side = room.rect.midX > 160 ? "right side" : "left side"
        return "Starting from \(startPoint), proceed straight down the main corridor. Your destination will be located on your \(side) of the hallway."
    }
}

// MARK: - Realistic Clinic Floor Plan
struct ClinicFloorPlanView: View {
    let floor: Int
    @Binding var selectedRoom: (name: String, rect: CGRect)?

    var userPos: CGPoint {
        switch floor {
        case 0: return CGPoint(x: 160, y: 340)
        default: return CGPoint(x: 35, y: 190)
        }
    }

    var rooms: [(String, CGRect)] {
        switch floor {
        case 0:
            return [
                ("Reception", CGRect(x: 25, y: 40, width: 100, height: 70)),
                ("General OPD", CGRect(x: 195, y: 40, width: 100, height: 70)),
                ("Pharmacy", CGRect(x: 25, y: 150, width: 90, height: 60)),
                ("Laboratory", CGRect(x: 205, y: 150, width: 90, height: 60)),
                ("Emergency", CGRect(x: 115, y: 240, width: 90, height: 60))
            ]
        case 1:
            return [
                ("Cardiology", CGRect(x: 25, y: 40, width: 100, height: 75)),
                ("Neurology", CGRect(x: 195, y: 40, width: 100, height: 75)),
                ("Radiology", CGRect(x: 25, y: 240, width: 100, height: 70)),
                ("ENT Clinic", CGRect(x: 195, y: 240, width: 100, height: 70)),
                ("Waiting Area", CGRect(x: 110, y: 155, width: 100, height: 50))
            ]
        default:
            return [
                ("Orthopedics", CGRect(x: 25, y: 40, width: 100, height: 80)),
                ("Ophthalmology", CGRect(x: 195, y: 40, width: 100, height: 80)),
                ("Physiotherapy", CGRect(x: 110, y: 240, width: 110, height: 70))
            ]
        }
    }

    var body: some View {
        GeometryReader { geo in
            let scale = geo.size.width / 320
            ZStack {
                Color(red: 0.96, green: 0.97, blue: 0.98).ignoresSafeArea()
                GridPattern()

                Rectangle()
                    .fill(Color.white)
                    .frame(width: geo.size.width * 0.85, height: 40 * scale)
                    .position(x: geo.size.width / 2, y: geo.size.height / 2)

                if let destination = selectedRoom {
                    Path { path in
                        path.move(to: CGPoint(x: userPos.x * scale, y: userPos.y * scale))
                        path.addLine(to: CGPoint(x: userPos.x * scale, y: geo.size.height / 2))
                        path.addLine(to: CGPoint(x: destination.rect.midX * scale, y: geo.size.height / 2))
                        path.addLine(to: CGPoint(x: destination.rect.midX * scale, y: (destination.rect.midY + (destination.rect.height/4)) * scale))
                    }
                    .stroke(Color.cfBlue, style: StrokeStyle(lineWidth: 5 * scale, lineCap: .round, lineJoin: .round, dash: [6, 4]))
                }

                ForEach(rooms, id: \.0) { room in
                    let scaledRect = CGRect(x: room.1.origin.x * scale, y: room.1.origin.y * scale, width: room.1.width * scale, height: room.1.height * scale)
                    Button {
                        withAnimation { selectedRoom = (name: room.0, rect: room.1) }
                    } label: {
                        Text(room.0)
                            .font(.system(size: max(10, 11 * scale), weight: .bold))
                            .foregroundColor(selectedRoom?.name == room.0 ? .white : .cfLabel2)
                            .multilineTextAlignment(.center)
                            .frame(width: scaledRect.width, height: scaledRect.height)
                            .background(RoundedRectangle(cornerRadius: 12).fill(selectedRoom?.name == room.0 ? Color.cfGreen : Color.white))
                            .overlay(RoundedRectangle(cornerRadius: 12).stroke(selectedRoom?.name == room.0 ? Color.cfGreen : Color.cfSep.opacity(0.3), lineWidth: 1))
                            .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 3)
                    }
                    .position(x: scaledRect.midX, y: scaledRect.midY)
                }

                MapPin(color: .cfBlue)
                    .frame(width: 32, height: 32)
                    .position(x: userPos.x * scale, y: userPos.y * scale)
            }
        }
        .clipped()
    }
}

// MARK: - Queue Status View
struct QueueStatusView: View {
    @State private var notifyWhenClose = true
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    QueueTokenCard().padding(.horizontal, 16).padding(.top, 8).padding(.bottom, 12)
                    SectionHeader(title: "Queue Updates")
                    VStack(spacing: 0) {
                        QueueRow(token: "042", subtitle: "Now Being Served", badge: ("Current", Color.cfGreen), isUser: false, isServing: true)
                        Divider().padding(.leading, 60)
                        QueueRow(token: "043", subtitle: "Next up", badge: ("2 min", Color.cfOrange), isUser: false, isServing: false)
                        Divider().padding(.leading, 60)
                        QueueRow(token: "047", subtitle: "5th in line", badge: ("~18 min", Color.cfBlue), isUser: true, isServing: false)
                    }
                    .background(Color.cfCard).cornerRadius(16).padding(.horizontal, 16).padding(.bottom, 10)
                    VStack(spacing: 0) {
                        CFToggleRow(emoji: "🔔", emojiColor: .cfOrange, title: "Notify when 2 ahead", subtitle: "Get alerted before your turn", isOn: $notifyWhenClose)
                    }
                    .background(Color.cfCard).cornerRadius(16).padding(.horizontal, 16).padding(.bottom, 24)
                }
            }
            .background(Color.cfBg.ignoresSafeArea())
            .navigationTitle("Queue Status")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

// MARK: - Appointment Details View
struct AppointmentDetailsView: View {
    @State private var selectedSegment = 0
    @State private var navigateToBooking = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    Picker("", selection: $selectedSegment) {
                        Text("Upcoming").tag(0)
                        Text("Past").tag(1)
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)

                    if selectedSegment == 0 {
                        upcomingSection
                    } else {
                        pastSection
                    }
                }
            }
            .background(Color.cfBg.ignoresSafeArea())
            .navigationTitle("Appointments")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { navigateToBooking = true } label: { Image(systemName: "plus") }
                }
            }
            .navigationDestination(isPresented: $navigateToBooking) { BookingStep1View() }
        }
    }

    var upcomingSection: some View {
        VStack(spacing: 0) {
            PrimaryAppointmentCard()
                .padding(.horizontal, 16)
                .padding(.bottom, 10)
            SectionHeader(title: "Upcoming This Week")
            VStack(spacing: 0) {
                CFNavRow(emoji: "🧪", emojiColor: .cfPurple, title: "Lab Tests", subtitle: "Fri 6 Mar · 10:00 AM · Lab B") {}
                Divider().padding(.leading, 60)
                CFNavRow(emoji: "💊", emojiColor: .cfGreen, title: "Pharmacy Pickup", subtitle: "Fri 6 Mar · After Lab") {}
            }
            .background(Color.cfCard).cornerRadius(16).padding(.horizontal, 16).padding(.bottom, 24)
        }
    }

    var pastSection: some View {
        VStack(spacing: 12) {
            SectionHeader(title: "History")
            VStack(spacing: 0) {
                CFNavRow(emoji: "👨‍⚕️", emojiColor: .cfBlue, title: "Dr. Amara Silva", subtitle: "Cardiology · 12 Feb 2026") {}
                Divider().padding(.leading, 60)
                CFNavRow(emoji: "👨‍⚕️", emojiColor: .cfBlue, title: "Dr. Ravi Mendis", subtitle: "General OPD · 20 Jan 2026") {}
            }
            .background(Color.cfCard).cornerRadius(16).padding(.horizontal, 16)
        }
    }
}

// MARK: - Missing Helper Components

struct PrimaryAppointmentCard: View {
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("TODAY").font(.system(size: 12, weight: .semibold)).foregroundColor(.white.opacity(0.8)).tracking(1)
                    Text("2:30 PM").font(.system(size: 24, weight: .bold)).foregroundColor(.white)
                    Text("Thursday, 4 March 2026").font(.system(size: 14)).foregroundColor(.white.opacity(0.85))
                }
                Spacer()
            }
            .padding(16).background(LinearGradient(colors: [.cfBlue, .cfTeal], startPoint: .leading, endPoint: .trailing))
            .cornerRadius(16, corners: [.topLeft, .topRight])

            VStack(spacing: 0) {
                HStack(spacing: 12) {
                    RoundedRectangle(cornerRadius: 12).fill(Color.cfBlue.opacity(0.08)).frame(width: 50, height: 50).overlay(Text("👨‍⚕️").font(.system(size: 24)))
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Dr. Nimal Perera").font(.system(size: 17, weight: .semibold))
                        Text("Cardiologist · Cardiology Dept.").font(.system(size: 13)).foregroundColor(.cfLabel3)
                    }
                    Spacer()
                    CFBadge(text: "Confirmed", color: .cfBlue)
                }
                .padding(.horizontal, 16).padding(.top, 14).padding(.bottom, 10)

                HStack(spacing: 10) {
                    InfoBox(label: "Room", value: "204")
                    InfoBox(label: "Floor", value: "2nd")
                    InfoBox(label: "Token", value: "C-12", valueColor: .cfBlue)
                }
                .padding(.horizontal, 16).padding(.bottom, 12)
            }
            .background(Color.cfCard).cornerRadius(16, corners: [.bottomLeft, .bottomRight])
        }
    }
}

struct InfoBox: View {
    let label: String; let value: String; var valueColor: Color = .primary
    var body: some View {
        VStack(spacing: 4) {
            Text(label).font(.system(size: 11)).foregroundColor(.cfLabel3)
            Text(value).font(.system(size: 16, weight: .bold)).foregroundColor(valueColor)
        }
        .frame(maxWidth: .infinity).padding(.vertical, 10).background(Color.cfFill).cornerRadius(10)
    }
}

struct QueueTokenCard: View {
    var body: some View {
        ZStack {
            LinearGradient.cfPrimary
            VStack(spacing: 8) {
                Text("Your Token").font(.system(size: 13)).foregroundColor(.white.opacity(0.8))
                Text("047").font(.system(size: 72, weight: .black)).foregroundColor(.white).tracking(-4)
                Text("General OPD · Dr. Perera").font(.system(size: 13)).foregroundColor(.white.opacity(0.8))
                HStack(spacing: 0) {
                    StatBox(value: "5", label: "Ahead")
                    Rectangle().fill(Color.white.opacity(0.3)).frame(width: 1, height: 40)
                    StatBox(value: "~18", label: "Min Wait")
                    Rectangle().fill(Color.white.opacity(0.3)).frame(width: 1, height: 40)
                    StatBox(value: "042", label: "Now Serving")
                }
                .background(Color.white.opacity(0.15)).cornerRadius(12).padding(.top, 4)
            }
            .padding(20)
        }
        .cornerRadius(20)
    }
}

struct StatBox: View {
    let value: String; let label: String
    var body: some View {
        VStack(spacing: 2) {
            Text(value).font(.system(size: 22, weight: .bold)).foregroundColor(.white)
            Text(label).font(.system(size: 11)).foregroundColor(.white.opacity(0.75))
        }
        .frame(maxWidth: .infinity).padding(.vertical, 10)
    }
}

struct QueueRow: View {
    let token: String; let subtitle: String; let badge: (String, Color)
    let isUser: Bool; let isServing: Bool
    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 10).fill(isUser ? Color.cfBlue.opacity(0.12) : (isServing ? Color.cfGreen : Color.cfFill)).frame(width: 40, height: 40)
                Text(token).font(.system(size: 13, weight: .bold)).foregroundColor(isUser ? .cfBlue : (isServing ? .white : .cfLabel2))
            }
            VStack(alignment: .leading, spacing: 2) {
                Text("Token \(token)\(isUser ? " (You)" : "")").font(.system(size: 17)).foregroundColor(isUser ? .cfBlue : .primary)
                Text(subtitle).font(.system(size: 13)).foregroundColor(.cfLabel3)
            }
            Spacer()
            CFBadge(text: badge.0, color: badge.1)
        }
        .padding(.horizontal, 16).padding(.vertical, 12)
    }
}

struct LegendItem: View {
    let color: Color; let label: String
    var body: some View {
        HStack(spacing: 8) {
            Circle().fill(color).frame(width: 12, height: 12)
            Text(label).font(.system(size: 13, weight: .semibold)).foregroundColor(.cfLabel2)
        }
    }
}

struct GridPattern: View {
    var body: some View {
        Canvas { context, size in
            context.stroke(Path { path in
                for x in stride(from: 0, through: size.width, by: 30) {
                    path.move(to: CGPoint(x: CGFloat(x), y: 0)); path.addLine(to: CGPoint(x: CGFloat(x), y: size.height))
                }
                for y in stride(from: 0, through: size.height, by: 30) {
                    path.move(to: CGPoint(x: 0, y: CGFloat(y))); path.addLine(to: CGPoint(x: size.width, y: CGFloat(y)))
                }
            }, with: .color(Color.gray.opacity(0.08)), lineWidth: 0.5)
        }
    }
}

struct MapPin: View {
    let color: Color
    var body: some View {
        ZStack {
            Circle().fill(color.opacity(0.15)).frame(width: 40, height: 40)
            Circle().fill(color).frame(width: 14, height: 14).overlay(Circle().stroke(Color.white, lineWidth: 3))
        }
    }
}

// MARK: - Rounded corner extension
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}
