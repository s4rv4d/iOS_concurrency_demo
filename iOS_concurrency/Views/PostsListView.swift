//
//  PostsListView.swift
//  iOS_concurrency
//
//  Created by Sarvad Shetty on 02/02/2026.
//

import SwiftUI

struct PostsListView: View {
    
    @StateObject var vm = PostListViewModel()
    var userId: Int?
    
    var body: some View {
        NavigationView {
            List {
                ForEach(vm.posts) { post in
                    VStack(alignment: .leading) {
                        Text(post.title)
                            .font(.headline)
                        Text(post.body)
                            .font(.callout)
                            .foregroundStyle(.secondary)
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
            .navigationTitle("Posts")
            .navigationBarTitleDisplayMode(.inline)
            .task {
                vm.userId = self.userId
                await vm.fetchPosts()
            }
        }
    }
}

#Preview {
    PostsListView(userId: 1)
}
