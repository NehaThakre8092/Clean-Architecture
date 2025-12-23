//
//  UserRepositoryImp.swift
//  ClearArchitectureDemo
//
//  Created by Orangebits iOS User on 16/12/25.
//

import Foundation


final class UserRepositoryImp: UserRepositories {
    
    private let apiClients: APIClient = APIClient()
    
    func fetchUsers() async throws -> [User] {
        
        let url = URL(string: "https://jsonplaceholder.typicode.com/users")!
        let dto: [UserDTO] = try await apiClients.fetch(url: url)
        
        return dto.map {
            User(id: $0.id, name: $0.name, email: $0.email)
        }
    }
}


final class UserRepositoryTestImp: UserRespositoryTest {
    
    private let apiClients: APIClient = APIClient()
    
    func fetchUser() async throws -> [UserModel] {
        let url = URL(string: "https://jsonplaceholder.typicode.com/users")!
        let dto: [UserModelDTO] = try await apiClients.fetch(url: url)
        
        return dto.map {
            UserModel(id: $0.id, name: $0.name, email: $0.email)
        }
    }
    
}
