import SwiftUI

struct LoginView: View {

    @ObservedObject var auth: AuthViewModel

    @State private var email = ""
    @State private var password = ""
    @State private var isLoading = false
    @State private var showError = false

    var body: some View {
        ZStack {

            // 🖼 Background image
            Image("login_background")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            // 🌑 Dark overlay (lisibilité)
            Color.black.opacity(0.65)
                .ignoresSafeArea()

            // 🧩 Login card
            VStack(spacing: 28) {

                // Title
                VStack(spacing: 8) {
                    Text("EFD Admin")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text("Administration panel")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))
                }

                // Email
                VStack(alignment: .leading, spacing: 6) {
                    Text("Email")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))

                    TextField("enter email", text: $email)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)
                        .padding()
                        .background(Color.white.opacity(0.08))
                        .cornerRadius(12)
                        .foregroundColor(.blue)
                }

                // Password
                VStack(alignment: .leading, spacing: 6) {
                    Text("Password")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))

                    SecureField("••••••••", text: $password)
                        .padding()
                        .background(Color.white.opacity(0.08))
                        .cornerRadius(12)
                        .foregroundColor(.white)
                }

                // Error
                if showError {
                    Text("Invalid credentials")
                        .font(.caption)
                        .foregroundColor(.red)
                }

                // Login button
                Button {
                    Task {
                        isLoading = true
                        let success = await auth.login(
                            email: email,
                            password: password
                        )
                        showError = !success
                        isLoading = false
                    }
                } label: {
                    HStack {
                        if isLoading {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Text("Sign In")
                                .fontWeight(.semibold)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(14)
                    .foregroundColor(.white)
                }
                .disabled(isLoading)

            }
            .padding(36)
            .frame(maxWidth: 420)
            .background(
                Color.black.opacity(0.55)
                    .blur(radius: 0)
            )
            .cornerRadius(24)
        }
    }
}
#Preview {
    LoginView(auth: AuthViewModel.shared)
        .preferredColorScheme(.dark)
}
