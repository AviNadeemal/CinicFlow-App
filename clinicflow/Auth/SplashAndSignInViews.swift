// SplashAndSignInViews.swift
import SwiftUI

// MARK: - Splash / Onboarding View
struct SplashView: View {
    @EnvironmentObject var appState: AppState
    @State private var navigateToSignIn = false
    @State private var navigateToRegister = false

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient.cfPrimary
                    .ignoresSafeArea()

                // Background decoration
                Circle().fill(Color.white.opacity(0.06)).frame(width: 300, height: 300).offset(x: 120, y: -200)
                Circle().fill(Color.white.opacity(0.04)).frame(width: 200, height: 200).offset(x: -120, y: 250)

                VStack(spacing: 0) {
                    Spacer()

                    // App icon
                    ZStack {
                        RoundedRectangle(cornerRadius: 24)
                            .fill(Color.white.opacity(0.2))
                            .frame(width: 90, height: 90)
                        Text("🏥").font(.system(size: 46))
                    }
                    .padding(.bottom, 24)

                    Text("Clinic Flow")
                        .font(.system(size: 36, weight: .heavy))
                        .foregroundColor(.white)
                        .tracking(-1)

                    Text("Navigate your clinic visit,\neffortlessly.")
                        .font(.system(size: 17))
                        .foregroundColor(.white.opacity(0.75))
                        .multilineTextAlignment(.center)
                        .padding(.top, 10)
                        .padding(.bottom, 48)

                    Spacer()

                    // CTA Buttons
                    VStack(spacing: 12) {
                        Button {
                            navigateToRegister = true
                        } label: {
                            Text("Get Started")
                                .font(.system(size: 17, weight: .bold))
                                .foregroundColor(.cfBlue)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color.white)
                                .cornerRadius(14)
                        }

                        Button {
                            // Takes user to the Sign In Form
                            navigateToSignIn = true
                        } label: {
                            Text("Sign In")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color.white.opacity(0.2))
                                .cornerRadius(14)
                                .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.white.opacity(0.3), lineWidth: 1))
                        }
                    }
                    .padding(.horizontal, 24)

                    Text("By continuing, you agree to our\nTerms of Service & Privacy Policy")
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.5))
                        .multilineTextAlignment(.center)
                        .padding(.top, 16)
                        .padding(.bottom, 40)
                }
            }
            .navigationDestination(isPresented: $navigateToSignIn) {
                SignInView()
            }
            .navigationDestination(isPresented: $navigateToRegister) {
                RegistrationStep1View()
            }
        }
    }
}

// MARK: - Sign In View
struct SignInView: View {
    @EnvironmentObject var appState: AppState
    @State private var email = "ans@email.com"
    @State private var password = ""
    @State private var navigateToRegister = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Welcome Back")
                        .font(.system(size: 28, weight: .bold))
                    Text("Sign in to continue")
                        .font(.system(size: 15))
                        .foregroundColor(.cfLabel2)
                }
                .padding(.horizontal, 24).padding(.top, 28).padding(.bottom, 32)

                CFInputField(label: "Email Address", text: $email, placeholder: "your@email.com")
                CFInputField(label: "Password", text: $password, placeholder: "Enter password", isSecure: true)
                    .padding(.top, 8)

                HStack {
                    Spacer()
                    Button("Forgot Password?") { }
                        .font(.system(size: 15)).foregroundColor(.cfBlue)
                }
                .padding(.horizontal, 16).padding(.top, 8).padding(.bottom, 16)

                // The Button that triggers the transition to Home
                CFPrimaryButton(title: "Sign In") {
                    // Update global state to trigger clinicflowApp's view switch
                    appState.isLoggedIn = true
                }

                HStack {
                    Rectangle().fill(Color.cfSep).frame(height: 1)
                    Text("or continue with").font(.system(size: 13)).foregroundColor(.cfLabel3)
                    Rectangle().fill(Color.cfSep).frame(height: 1)
                }
                .padding(16)

                HStack(spacing: 10) {
                    SocialButton(title: "🍎  Apple") {}
                    SocialButton(title: "G  Google") {}
                }
                .padding(.horizontal, 16)

                HStack {
                    Spacer()
                    Text("Don't have an account? ").font(.system(size: 15)).foregroundColor(.cfLabel2)
                    Button("Sign Up") { navigateToRegister = true }
                        .font(.system(size: 15, weight: .semibold)).foregroundColor(.cfBlue)
                    Spacer()
                }
                .padding(.top, 20).padding(.bottom, 40)
            }
        }
        .background(Color.cfBg.ignoresSafeArea())
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $navigateToRegister) {
            RegistrationStep1View()
        }
    }
}

struct SocialButton: View {
    let title: String
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Text(title).font(.system(size: 15, weight: .semibold)).foregroundColor(.primary)
                .frame(maxWidth: .infinity).padding(.vertical, 12)
                .background(Color.cfCard).cornerRadius(12)
                .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.cfSep, lineWidth: 0.5))
        }
    }
}
