//
//  UserRepositories.swift
//  ClearArchitectureDemo
//
//  Created by Orangebits iOS User on 16/12/25.
//

import Foundation


protocol UserRepositories {
    func fetchUsers() async throws -> [User]
}


protocol UserRespositoryTest {
    func fetchUser() async throws -> [UserModel]
}
