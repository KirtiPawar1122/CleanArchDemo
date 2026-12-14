//
//  UserMapper.swift
//  MyApp
//
//  Created by Rushikesh Sawant on 10/12/26.
//

import Foundation


struct UserMapper {
    
    static func mapdata(_ dto: UserDTO) -> UserModel {
        UserModel(id: dto.id, name: dto.name, username: dto.username)
    }
}
