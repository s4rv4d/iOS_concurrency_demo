//
//  PostsListView.swift
//  iOS_concurrency
//
//  Created by Sarvad Shetty on 02/02/2026.
//

import SwiftUI

struct PostsListView: View {
    
    var posts: [Post] = []
    
    var body: some View {
        NavigationView {
            List {
                ForEach(posts) { post in
                    VStack(alignment: .leading) {
                        Text(post.title)
                            .font(.headline)
                        Text(post.body)
                            .font(.callout)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .listStyle(.plain)
            .navigationTitle("Posts")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    PostsListView()
}
