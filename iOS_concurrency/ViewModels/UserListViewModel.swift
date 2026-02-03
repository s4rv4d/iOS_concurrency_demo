//
//  UserListViewModel.swift
//  iOS_concurrency
//
//  Created by Sarvad Shetty on 02/02/2026.
//

import Foundation
import Combine

class UserListViewModel: ObservableObject {
    @Published var userAndPosts: [UserAndPosts] = []
    @Published var isLoading = false
    @Published var showAlert = false
    @Published var errorMessage: String?
    
    @MainActor
    func fetchUsers() async {
        let apiService = APIService(urlString: "https://jsonplaceholder.typicode.com/users")
        let apiService2 = APIService(urlString: "https://jsonplaceholder.typicode.com/posts")
        isLoading.toggle()
        
        defer {
            self.isLoading.toggle()
        }
        
        do {
            async let users: [User] = try await apiService.getJSON()
            async let posts: [Post] = try await apiService2.getJSON()
            
            let (fetchedUsers, fetchedPosts) = await (try users, try posts)
            
            for user in fetchedUsers {
                let userPosts = fetchedPosts.filter { $0.userId == user.id }
                let newUserAndPost = UserAndPosts(user: user, posts: userPosts)
                userAndPosts.append(newUserAndPost)
            }
        } catch {
            self.showAlert = true
            self.errorMessage = error.localizedDescription + "\n Please contact developer"
        }
    }
}
