import SwiftUI

struct LoginView: View {

    @ObservedObject var auth: AuthViewModel

    @State private var email = ""
    @State private var password = ""
    @State private var isLoading = false
    @State private var showError = false

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            HStack(spacing: 0) {

                VStack {
                    Spacer()

                    Image("login_image")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 320)
                        .opacity(0.9)

                    Spacer()
                }
                .frame(maxWidth: .infinity)
                .background(Color.black)

                
                VStack(alignment: .leading, spacing: 32) {

                    VStack(alignment: .leading, spacing: 6) {
                        Text("EFD Admin")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        Text("Administration panel")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }

                    VStack(spacing: 20) {

                        VStack(alignment: .leading, spacing: 6) {
                            Text("Email")
                                .font(.caption)
                                .foregroundColor(.gray)

                            TextField("Entrer votre e-mail", text: $email)
                                .textInputAutocapitalization(.never)
                                .keyboardType(.emailAddress)
                                .padding()
                                .background(Color.white.opacity(0.05))
                                .cornerRadius(8)
                                .foregroundColor(.white)
                        }

                        VStack(alignment: .leading, spacing: 6) {
                            Text("Password")
                                .font(.caption)
                                .foregroundColor(.gray)

                            SecureField("••••••••", text: $password)
                                .padding()
                                .background(Color.white.opacity(0.05))
                                .cornerRadius(8)
                                .foregroundColor(.white)
                        }

                        if showError {
                            Text("Invalid credentials")
                                .font(.caption)
                                .foregroundColor(.red)
                        }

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
                                    ProgressView().tint(.white)
                                } else {
                                    Text("Sign in")
                                        .fontWeight(.medium)
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(8)
                            .foregroundColor(.white)
                        }
                        .disabled(isLoading)
                    }
                    .frame(maxWidth: 360)

                }
                .padding(48)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
}

#Preview {
    LoginView(auth: AuthViewModel.shared)
        .preferredColorScheme(.dark)
}
