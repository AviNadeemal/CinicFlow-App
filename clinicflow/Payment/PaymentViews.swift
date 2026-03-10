//
//  PaymentViews.swift
//  clinicflow
//
//  Created  on 2026-03-04.
//

// PaymentViews.swift
// Clinic Flow – Payment Steps 1, 2, 3

import SwiftUI

// MARK: - Payment Step 1: Review
struct PaymentReviewView: View {
    @State private var navigateNext = false

    let lineItems: [(String, String, Bool)] = [
        ("Cardiology Consultation", "LKR 2,500", false),
        ("Lab Tests (3)", "LKR 3,200", false),
        ("X-Ray", "LKR 1,800", false),
        ("Pharmacy", "LKR 890", false),
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Step 1 of 3").font(.system(size: 13)).foregroundColor(.cfLabel3)
                    Text("Payment Review").font(.system(size: 22, weight: .bold)).tracking(-0.3)
                }
                .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 8)

                StepProgressBar(totalSteps: 3, currentStep: 1).padding(.bottom, 12)

                // Invoice
                VStack(spacing: 0) {
                    // Invoice header
                    HStack {
                        Text("INVOICE #INV-2026-0342")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.cfLabel3)
                            .tracking(0.5)
                        Spacer()
                        Text("4 Mar 2026").font(.system(size: 13)).foregroundColor(.cfLabel3)
                    }
                    .padding(16)

                    Divider().padding(.horizontal, 16)

                    // Line items
                    VStack(spacing: 12) {
                        ForEach(lineItems, id: \.0) { item in
                            HStack {
                                Text(item.0).font(.system(size: 15))
                                Spacer()
                                Text(item.1).font(.system(size: 15))
                            }
                        }
                        Divider()
                        HStack {
                            Text("Subtotal").font(.system(size: 13)).foregroundColor(.cfLabel3)
                            Spacer()
                            Text("LKR 8,390").font(.system(size: 13)).foregroundColor(.cfLabel3)
                        }
                        HStack {
                            Text("Insurance Cover").font(.system(size: 15)).foregroundColor(.cfGreen)
                            Spacer()
                            Text("-LKR 2,000").font(.system(size: 15)).foregroundColor(.cfGreen)
                        }
                    }
                    .padding(.horizontal, 16).padding(.vertical, 12)

                    Divider().padding(.horizontal, 16)

                    HStack {
                        Text("Total Due").font(.system(size: 17, weight: .bold))
                        Spacer()
                        Text("LKR 6,390")
                            .font(.system(size: 26, weight: .heavy))
                            .foregroundColor(.cfBlue)
                    }
                    .padding(16)
                }
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                .padding(.bottom, 10)

                // Insurance
                HStack(spacing: 12) {
                    Text("🏥").font(.system(size: 24))
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Insurance: AIA Health").font(.system(size: 17))
                        Text("Policy #AIA-LK-84521").font(.system(size: 13)).foregroundColor(.cfLabel3)
                    }
                    Spacer()
                    CFBadge(text: "Applied", color: .cfGreen)
                }
                .padding(16)
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                .padding(.bottom, 16)

                CFPrimaryButton(title: "Proceed to Checkout") { navigateNext = true }
                    .padding(.bottom, 40)
            }
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationTitle("Payment")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $navigateNext) {
            PaymentCheckoutView()
        }
    }
}

// MARK: - Payment Step 2: Checkout
struct PaymentCheckoutView: View {
    @State private var selectedMethod = 0
    @State private var navigateNext = false

    let methods: [(String, String, String, Color)] = [
        ("VISA", "Visa •••• 4521", "Expires 08/28", Color(red: 26/255, green: 31/255, blue: 113/255)),
        ("MC", "Mastercard •••• 8822", "Expires 03/27", Color(red: 235/255, green: 0, blue: 27/255)),
        ("🍎", "Apple Pay", "Touch ID or Face ID", .black),
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Step 2 of 3").font(.system(size: 13)).foregroundColor(.cfLabel3)
                    Text("Checkout").font(.system(size: 22, weight: .bold)).tracking(-0.3)
                }
                .padding(.horizontal, 20).padding(.top, 16).padding(.bottom, 8)

                StepProgressBar(totalSteps: 3, currentStep: 2).padding(.bottom, 12)

                // Amount
                VStack(spacing: 4) {
                    Text("Amount Due").font(.system(size: 13)).foregroundColor(.cfLabel3)
                    Text("LKR 6,390")
                        .font(.system(size: 48, weight: .heavy))
                        .tracking(-2)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)

                SectionHeader(title: "Payment Method")

                VStack(spacing: 0) {
                    ForEach(0..<methods.count, id: \.self) { i in
                        let method = methods[i]
                        Button { selectedMethod = i } label: {
                            HStack(spacing: 12) {
                                // Card logo
                                ZStack {
                                    RoundedRectangle(cornerRadius: 6)
                                        .fill(method.3)
                                        .frame(width: 44, height: 30)
                                    Text(method.0)
                                        .font(.system(size: i == 2 ? 18 : 10, weight: .bold))
                                        .foregroundColor(.white)
                                }

                                VStack(alignment: .leading, spacing: 2) {
                                    Text(method.1).font(.system(size: 17, weight: .semibold)).foregroundColor(.primary)
                                    Text(method.2).font(.system(size: 13)).foregroundColor(.cfLabel3)
                                }
                                Spacer()

                                // Radio
                                ZStack {
                                    Circle()
                                        .stroke(selectedMethod == i ? Color.cfBlue : Color.cfSep, lineWidth: 2)
                                        .frame(width: 22, height: 22)
                                    if selectedMethod == i {
                                        Circle().fill(Color.cfBlue).frame(width: 12, height: 12)
                                    }
                                }
                            }
                            .padding(.horizontal, 16).padding(.vertical, 14)
                            .background(selectedMethod == i ? Color.cfBlue.opacity(0.04) : Color.cfCard)
                        }
                        if i < methods.count - 1 { Divider().padding(.leading, 72) }
                    }
                }
                .background(Color.cfCard)
                .cornerRadius(16)
                .padding(.horizontal, 16)
                .padding(.bottom, 10)

                // Security badge
                HStack(spacing: 8) {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 16))
                        .foregroundColor(.cfGreen)
                    Text("Secured by 256-bit SSL encryption")
                        .font(.system(size: 13))
                        .foregroundColor(.cfLabel3)
                }
                .padding(.horizontal, 16).padding(.vertical, 12)
                .background(Color.cfGreen.opacity(0.06))
                .cornerRadius(12)
                .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.cfGreen.opacity(0.2), lineWidth: 1))
                .padding(.horizontal, 16)
                .padding(.bottom, 16)

                CFPrimaryButton(title: "Pay LKR 6,390") { navigateNext = true }
                    .padding(.bottom, 40)
            }
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationTitle("Checkout")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $navigateNext) {
            PaymentSuccessView()
        }
    }
}

// MARK: - Payment Step 3: Success
struct PaymentSuccessView: View {
    @Environment(\.dismiss) var dismiss
    @State private var showCheckmark = false
    @State private var showContent = false

    var body: some View {
        VStack(spacing: 0) {
            // Progress
            StepProgressBar(totalSteps: 3, currentStep: 3)
                .padding(.top, 8)
                .padding(.bottom, 16)

            Spacer()

            // Success icon
            ZStack {
                Circle()
                    .fill(Color.cfGreen)
                    .frame(width: 90, height: 90)
                    .shadow(color: .cfGreen.opacity(0.4), radius: 20, x: 0, y: 8)
                    .scaleEffect(showCheckmark ? 1.0 : 0.1)
                    .animation(.spring(response: 0.5, dampingFraction: 0.6), value: showCheckmark)

                Image(systemName: "checkmark")
                    .font(.system(size: 44, weight: .bold))
                    .foregroundColor(.white)
                    .opacity(showCheckmark ? 1 : 0)
                    .animation(.easeIn(duration: 0.2).delay(0.3), value: showCheckmark)
            }
            .padding(.bottom, 20)

            Text("Payment Successful!")
                .font(.system(size: 26, weight: .heavy))
                .tracking(-0.5)
                .opacity(showContent ? 1 : 0)
                .animation(.easeIn(duration: 0.3).delay(0.4), value: showContent)

            Text("Your payment of ")
                .font(.system(size: 15)) +
            Text("LKR 6,390")
                .font(.system(size: 15, weight: .bold)) +
            Text(" has been received.")
                .font(.system(size: 15))

            Text("")
            // Receipt card
            VStack(spacing: 12) {
                ReceiptRow(label: "Transaction ID", value: "#TXN-20260304-7821")
                ReceiptRow(label: "Date & Time", value: "4 Mar 2026 · 9:41 AM")
                ReceiptRow(label: "Method", value: "Visa •••• 4521")
                HStack {
                    Text("Status").font(.system(size: 15)).foregroundColor(.cfLabel3)
                    Spacer()
                    CFBadge(text: "Paid", color: .cfGreen)
                }
            }
            .padding(16)
            .background(Color.cfCard)
            .cornerRadius(16)
            .padding(.horizontal, 24)
            .padding(.top, 20)
            .opacity(showContent ? 1 : 0)
            .animation(.easeIn(duration: 0.3).delay(0.5), value: showContent)

            Spacer()

            // Action buttons
            HStack(spacing: 12) {
                Button {
                    // Share receipt
                } label: {
                    HStack {
                        Image(systemName: "doc.text")
                        Text("Receipt")
                    }
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.cfBlue)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.cfFill)
                    .cornerRadius(14)
                }

                Button { dismiss() } label: {
                    Text("Back to Home")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.cfBlue)
                        .cornerRadius(14)
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 40)
            .opacity(showContent ? 1 : 0)
            .animation(.easeIn(duration: 0.3).delay(0.6), value: showContent)
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationBarBackButtonHidden()
        .onAppear {
            showCheckmark = true
            showContent = true
        }
    }
}

struct ReceiptRow: View {
    let label: String; let value: String
    var body: some View {
        HStack {
            Text(label).font(.system(size: 15)).foregroundColor(.cfLabel3)
            Spacer()
            Text(value).font(.system(size: 13, weight: .medium))
        }
    }
}

#Preview { PaymentReviewView() }
