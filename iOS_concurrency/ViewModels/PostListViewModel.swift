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
    var userId: Int? = nil
    
    func fetchPosts() {
        if let userId = self.userId {
            let apiService = APIService(urlString: "https://jsonplaceholder.typicode.com/users/\(userId)/posts")
            apiService.getJSON { (result: Result<[Post], APIError>) in
                switch result {
                case .success(let posts):
                    DispatchQueue.main.async {
                        self.posts = posts
                    }
                case .failure(let error):
                    print(error)
                }
            }
        }
    }
}
