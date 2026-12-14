//
//  UserRepository.swift
//  MyApp
//
//  Created by Rushikesh Sawant on 10/12/26.
//

import Foundation


class UserRepository: UserRespositoryProtocol {

    
    private let apimanager: APIManagerProtocol
    
    init(apimanager: APIManagerProtocol) {
        self.apimanager = apimanager
    }
    
    func getData() async throws -> [UserModel] {
        
        let userdto = try await apimanager.userdata()
        return userdto.map { dto in
            UserMapper.mapdata(dto)
        }
    }
    
}
