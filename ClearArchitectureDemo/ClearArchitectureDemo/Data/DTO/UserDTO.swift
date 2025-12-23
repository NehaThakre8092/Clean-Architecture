//
//  UserDTO.swift
//  ClearArchitectureDemo
//
//  Created by Orangebits iOS User on 16/12/25.
//

import Foundation

struct UserDTO: Decodable {
    let id : Int
    let name : String
    let email : String
}

struct UserModelDTO: Decodable {
    let id: Int
    let name: String
    let email: String
}
