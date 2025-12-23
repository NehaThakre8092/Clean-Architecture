//
//  UserViewModel.swift
//  ClearArchitectureDemo
//
//  Created by Orangebits iOS User on 16/12/25.
//

import Foundation

@MainActor
final class UserViewModel: ObservableObject {
    @Published var user: [User] = []
    @Published var isLoading: Bool = false
    
    private let fetchUsersUseCase: FetchUserUseCase
    
    init(fetchUsersUseCase: FetchUserUseCase) {
        self.fetchUsersUseCase = fetchUsersUseCase
    }
    
    func loadUsers() {
        isLoading = true
        Task {
            do {
                self.user = try await self.fetchUsersUseCase.excuse()
            } catch {
                print("Error: \(error)")
            }
            self.isLoading = false
        }
    }
}


final class UserViewModelTest: ObservableObject {
    @Published var user: [UserModel] = []
    @Published var isLoading: Bool = false
    
    private let fetchUsersUseCase: FetchUserUseCase
    
    init(fetchUsersUseCase: FetchUserUseCase) {
        self.fetchUsersUseCase = fetchUsersUseCase
    }
    
    func loadUsers() {
        isLoading = true
        Task {
            do {
                self.user = try await self.fetchUsersUseCase.excuse()
            } catch {
                print("Error: \(error)")
            }
            self.isLoading = false
        }
    }
}
