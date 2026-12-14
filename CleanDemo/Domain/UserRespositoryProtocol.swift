//
//  UserRespositoryProtocol.swift
//  MyApp
//
//  Created by Rushikesh Sawant on 10/12/26.
//

import Foundation

protocol UserRespositoryProtocol {
    func getData() async throws -> [UserModel]
}
