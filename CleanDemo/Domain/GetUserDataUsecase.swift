//
//  GetUserDataUsecase.swift
//  MyApp
//
//  Created by Rushikesh Sawant on 10/12/26.
//

import Foundation

protocol GetUserDataUsecaseProtocol{
    func executeData() async throws -> [UserModel]
}

class GetUserDataUsecase: GetUserDataUsecaseProtocol {
    
    private let repository: UserRespositoryProtocol
    
    init(repository: UserRespositoryProtocol) {
        self.repository = repository
    }
    
    func executeData() async throws -> [UserModel] {
        try await repository.getData()
    }
}
