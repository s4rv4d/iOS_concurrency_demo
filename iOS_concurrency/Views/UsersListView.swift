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
                ForEach(vm.userAndPosts) { userAndPosts in
                    NavigationLink {
                        PostsListView(posts: userAndPosts.posts)
                    } label: {
                        HStack(alignment: .center) {
                            VStack(alignment: .leading) {
                                Text(userAndPosts.user.name)
                                    .font(.title)
                                Text(userAndPosts.user.email)
                            }
                            Spacer()
                            Text("(\(userAndPosts.numberOfPost))")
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
