//
//  UserAndPosts.swift
//  iOS_concurrency
//
//  Created by Sarvad Shetty on 03/02/2026.
//

import Foundation

struct UserAndPosts: Identifiable {
    var id = UUID()
    let user: User
    let posts: [Post]
    var numberOfPost: Int {
        return posts.count
    }
}
