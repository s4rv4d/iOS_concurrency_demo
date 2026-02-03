//
//  PostListViewModel.swift
//  iOS_concurrency
//
//  Created by Sarvad Shetty on 02/02/2026.
//

import Foundation
import Combine

class PostListViewModel: ObservableObject {
    
    @Published var posts: [Post] = []
    @Published var isLoading = false
    @Published var showAlert = false
    @Published var errorMessage: String?
    
    var userId: Int? = nil
    
    @MainActor
    func fetchPosts() async {
        if let userId = self.userId {
            let apiService = APIService(urlString: "https://jsonplaceholder.typicode.com/users/\(userId)/posts")
            isLoading.toggle()
            
            defer {
                self.isLoading.toggle()
            }
            
            do {
                posts = try await apiService.getJSON()
            } catch {
                self.showAlert = true
                self.errorMessage = error.localizedDescription + "\n Please contact developer"
            }
        }
    }
}
