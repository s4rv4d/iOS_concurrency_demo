//
//  Post.swift
//  iOS_concurrency
//
//  Created by Sarvad Shetty on 02/02/2026.
//

import Foundation

// Source: https://jsonplaceholder.typicode.com/posts
// Single User's posts: https://jsonplaceholder.typicode.com/users/1/posts

struct Post: Codable, Identifiable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}
