//
//  UserListView.swift
//  ClearArchitectureDemo
//
//  Created by Orangebits iOS User on 16/12/25.
//

import SwiftUI

struct UserListView: View {
    
    @StateObject private var viewModel: UserViewModel
    
    init() {
        let repositiory = UserRepositoryImp()
        let usesCase = FetchUserUseCase(repository: repositiory)
        _viewModel = StateObject(wrappedValue: UserViewModel(fetchUsersUseCase: usesCase))
        
    }
    
    var body: some View {
        NavigationView {
            List(viewModel.user, id: \.id) { user in
                VStack(alignment: .leading) {
                    Text(user.name).font(.headline)
                    Text(user.email).font(.subheadline)
                }
            }.onAppear {
                viewModel.loadUsers()
            }
        }
    }
}

#Preview {
    UserListView()
}
