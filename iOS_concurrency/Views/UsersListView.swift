//
//  UsersListView.swift
//  iOS_concurrency
//
//  Created by Sarvad Shetty on 02/02/2026.
//

import SwiftUI

struct UsersListView: View {
    
    @StateObject var vm = UserListViewModel()
    
    var body: some View {
        NavigationView {
            List {
                ForEach(vm.users) { user in
                    NavigationLink {
                        PostsListView(userId: user.id)
                    } label: {
                        VStack(alignment: .leading) {
                            Text(user.name)
                                .font(.title)
                            Text(user.email)
                        }
                    }
                }
            }
            .overlay(content: {
                if self.vm.isLoading {
                    ProgressView()
                }
            })
            .alert("App Error", isPresented: $vm.showAlert, actions: {
                Button("OK") {
                }
            }, message: {
                if let errorMessage = vm.errorMessage {
                    Text(errorMessage)
                }
            })
            .listStyle(.plain)
            .navigationTitle("Users")
            .task {
                await vm.fetchUsers()
            }
        }
    }
}

#Preview {
    UsersListView(vm: UserListViewModel())
}
