//
//  FetchUserUseCase.swift
//  ClearArchitectureDemo
//
//  Created by Orangebits iOS User on 16/12/25.
//

import Foundation

final class FetchUserUseCase {
    
    private let repository: UserRepositories
    
    init(repository: UserRepositories) {
        self.repository = repository
    }
    
    func excuse() async throws -> [User] {
        try await repository.fetchUsers()
    }
}

final class FetchUserUseCaseTest {
    private let resp: UserRespositoryTest
    
    init(resp: UserRespositoryTest) {
        self.resp = resp
    }
    
    func excuse() async throws -> [UserModel] {
        try await resp.fetchUser()
    }
}
