//
//  UserListViewModel.swift
//  iOS_concurrency
//
//  Created by Sarvad Shetty on 02/02/2026.
//

import Foundation
import Combine

class UserListViewModel: ObservableObject {
    @Published var users: [User] = []
    @Published var isLoading = false
    @Published var showAlert = false
    @Published var errorMessage: String?
    
    @MainActor
    func fetchUsers() async {
        let apiService = APIService(urlString: "https://jsonplaceholder.typicode.com/users")
        isLoading.toggle()
        
        defer {
            self.isLoading.toggle()
        }
        
        do {
            users = try await apiService.getJSON()
        } catch {
            self.showAlert = true
            self.errorMessage = error.localizedDescription + "\n Please contact developer"
        }
    }
}
