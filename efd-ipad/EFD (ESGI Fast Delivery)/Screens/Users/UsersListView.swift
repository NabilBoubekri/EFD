//
//  UsersListView.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 17/12/2025.
//


import SwiftUI

struct UsersListView: View {
    
    @StateObject var userViewModel: UsersViewModel = .init()
    
    @Binding var selectedUser: User? //
    
    let onCreate: () -> Void
    
    private let columns: [GridItem] = [
        GridItem(.adaptive(minimum: 320), spacing: 24)

]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            if userViewModel.isLoading{
                
                ProgressView("Chargement des packages...patience")
                    .foregroundColor(Color.gray) // couleur de la
            } else if let error = userViewModel.errorMessage {
                
                Text(error)
                    .foregroundColor(.red)
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 32) {

                        usersSection(
                            title: "Administrateurs",
                            users: users(for: .admin)
                        )

                        usersSection(
                            title: "Livreurs",
                            users: users(for: .courier)
                        )

                        usersSection(
                            title: "Clients",
                            users: users(for: .client)
                        )
                    }
                    .padding(32)
                }
            }
        }
        .navigationBarTitle("Users")
        .task{
            await userViewModel.loadUsers()
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    onCreate()
                } label: {
                    Image(systemName: "plus")
                }
            }
        }

    }
    
    private func users(for role: UserRole) -> [User] {
           userViewModel.users.filter { $0.role == role }
       }

       private func usersSection(
           title: String,
           users: [User]
       ) -> some View {
           VStack(alignment: .leading, spacing: 16) {

               HStack {
                   Text(title)
                       .font(.title3.bold())
                       .foregroundColor(.white)

                   Spacer()

                   Text("\(users.count)")
                       .foregroundColor(.gray)
               }

               Divider()
                   .background(Color.white.opacity(0.2))

               LazyVGrid(columns: columns, spacing: 24) {
                   ForEach(users) { user in
                       Button {
                           selectedUser = user
                       } label: {
                           UserCardView(user: user)
                       }
                       .buttonStyle(.plain)

                   }
               }
           }
       }
   }


