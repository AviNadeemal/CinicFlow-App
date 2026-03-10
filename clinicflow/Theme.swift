//
//  Theme.swift
//  clinicflow
//
//  Created on 2026-03-04.
//

// Theme.swift
// Clinic Flow – Design System & Reusable Components

import SwiftUI

// MARK: - Color Theme
extension Color {
    static let cfBlue     = Color(red: 0/255, green: 122/255, blue: 255/255)
    static let cfGreen    = Color(red: 52/255, green: 199/255, blue: 89/255)
    static let cfRed      = Color(red: 255/255, green: 59/255, blue: 48/255)
    static let cfOrange   = Color(red: 255/255, green: 149/255, blue: 0/255)
    static let cfPurple   = Color(red: 175/255, green: 82/255, blue: 222/255)
    static let cfTeal     = Color(red: 50/255, green: 173/255, blue: 230/255)
    static let cfBg       = Color(UIColor.systemGroupedBackground)
    static let cfCard     = Color(UIColor.secondarySystemGroupedBackground)
    static let cfLabel2   = Color(UIColor.secondaryLabel)
    static let cfLabel3   = Color(UIColor.tertiaryLabel)
    static let cfSep      = Color(UIColor.separator)
    static let cfFill     = Color(UIColor.systemFill)
}

// MARK: - Gradient
extension LinearGradient {
    static let cfPrimary = LinearGradient(
        colors: [.cfBlue, Color(red: 88/255, green: 86/255, blue: 214/255)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

// MARK: - Step Progress Bar
struct StepProgressBar: View {
    let totalSteps: Int
    let currentStep: Int

    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 0) {
                ForEach(1...totalSteps, id: \.self) { step in
                    Circle()
                        .fill(stepColor(step))
                        .frame(width: 28, height: 28)
                        .overlay {
                            if step < currentStep {
                                Image(systemName: "checkmark")
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundColor(.white)
                            } else {
                                Text("\(step)")
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundColor(step == currentStep ? .white : .cfLabel2)
                            }
                        }
                    if step < totalSteps {
                        Rectangle()
                            .fill(step < currentStep ? Color.cfGreen : Color.cfFill)
                            .frame(height: 2)
                    }
                }
            }
            .padding(.horizontal, 20)

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.cfFill)
                        .frame(height: 4)
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.cfBlue)
                        .frame(width: geo.size.width * CGFloat(currentStep) / CGFloat(totalSteps), height: 4)
                        .animation(.easeInOut, value: currentStep)
                }
            }
            .frame(height: 4)
            .padding(.horizontal, 16)
        }
    }

    private func stepColor(_ step: Int) -> Color {
        if step < currentStep { return .cfGreen }
        if step == currentStep { return .cfBlue }
        return .cfFill
    }
}

// MARK: - CF Badge
struct CFBadge: View {
    let text: String
    let color: Color

    var body: some View {
        Text(text)
            .font(.system(size: 12, weight: .semibold))
            .foregroundColor(color)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(color.opacity(0.12))
            .cornerRadius(20)
    }
}

// MARK: - CF Icon Circle
struct CFIconCircle: View {
    let emoji: String
    let color: Color
    var size: CGFloat = 44

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.27)
                .fill(color.opacity(0.12))
                .frame(width: size, height: size)
            Text(emoji)
                .font(.system(size: size * 0.48))
        }
    }
}

// MARK: - CF Primary Button
struct CFPrimaryButton: View {
    let title: String
    var color: Color = .cfBlue
    var disabled: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 17, weight: .semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(disabled ? Color.cfFill : color)
                .cornerRadius(14)
        }
        .disabled(disabled)
        .padding(.horizontal, 16)
    }
}

// MARK: - CF Secondary Button
struct CFSecondaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 17, weight: .semibold))
                .foregroundColor(.cfBlue)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(Color.cfFill)
                .cornerRadius(14)
        }
        .padding(.horizontal, 16)
    }
}

// MARK: - CF Input Field
struct CFInputField: View {
    let label: String
    @Binding var text: String
    var placeholder: String = ""
    var isSecure: Bool = false

    @State private var showPassword = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.cfLabel2)
            ZStack(alignment: .trailing) {
                Group {
                    if isSecure && !showPassword {
                        SecureField(placeholder, text: $text)
                    } else {
                        TextField(placeholder, text: $text)
                    }
                }
                .font(.system(size: 17))
                .padding(14)
                .background(Color.cfCard)
                .cornerRadius(10)
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.cfSep, lineWidth: 0.5))

                if isSecure {
                    Button(showPassword ? "Hide" : "Show") { showPassword.toggle() }
                        .font(.system(size: 15))
                        .foregroundColor(.cfBlue)
                        .padding(.trailing, 14)
                }
            }
        }
        .padding(.horizontal, 16)
    }
}

// MARK: - CF Toggle Row
struct CFToggleRow: View {
    let emoji: String
    let emojiColor: Color
    let title: String
    let subtitle: String?
    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: 12) {
            CFIconCircle(emoji: emoji, color: emojiColor)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 17))
                if let sub = subtitle {
                    Text(sub)
                        .font(.system(size: 13))
                        .foregroundColor(.cfLabel3)
                }
            }
            Spacer()
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(.cfGreen)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
}

// MARK: - CF Nav Row
struct CFNavRow: View {
    let emoji: String
    let emojiColor: Color
    let title: String
    var subtitle: String? = nil
    var badge: (String, Color)? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                CFIconCircle(emoji: emoji, color: emojiColor)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 17))
                        .foregroundColor(.primary)
                    if let sub = subtitle {
                        Text(sub)
                            .font(.system(size: 13))
                            .foregroundColor(.cfLabel3)
                    }
                }
                Spacer()
                if let (bText, bColor) = badge {
                    CFBadge(text: bText, color: bColor)
                } else {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.cfSep)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
        }
    }
}

// MARK: - Section Header
struct SectionHeader: View {
    let title: String
    var body: some View {
        Text(title.uppercased())
            .font(.system(size: 13, weight: .semibold))
            .foregroundColor(.cfLabel2)
            .tracking(1)
            .padding(.horizontal, 16)
            .padding(.top, 12)
            .padding(.bottom, 4)
    }
}

// MARK: - Timeline Item
struct TimelineItem: View {
    let title: String
    let subtitle: String
    let status: TimelineStatus
    let isLast: Bool

    enum TimelineStatus { case done, active, pending }

    var dotColor: Color {
        switch status {
        case .done: return .cfGreen
        case .active: return .cfBlue
        case .pending: return .cfSep
        }
    }

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(spacing: 0) {
                Circle()
                    .fill(dotColor)
                    .frame(width: 14, height: 14)
                    .overlay {
                        if status == .active {
                            Circle()
                                .stroke(dotColor.opacity(0.3), lineWidth: 4)
                        }
                    }
                    .padding(.top, 3)
                if !isLast {
                    Rectangle()
                        .fill(Color.cfFill)
                        .frame(width: 2)
                        .frame(minHeight: 24)
                }
            }
            .frame(width: 20)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 15, weight: status == .active ? .semibold : .regular))
                    .foregroundColor(status == .active ? .cfBlue : .primary)
                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundColor(.cfLabel3)
            }
            .padding(.bottom, isLast ? 0 : 16)
            Spacer()
        }
    }
}
