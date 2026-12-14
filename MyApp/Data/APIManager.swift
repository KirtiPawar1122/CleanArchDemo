//
//  APIManager.swift
//  MyApp
//
//  Created by Rushikesh Sawant on 10/12/26.
//

import Foundation

protocol APIManagerProtocol {
    func userdata() async throws -> [UserDTO]
    //func userdata<T>() async throws -> [T]
    //unit test case api
}

class APIManager: APIManagerProtocol {
    private let session: URLSession
    private let endpoint: URL

    init(
        session: URLSession = .shared,
        endpoint: URL = URL(string: "https://jsonplaceholder.typicode.com/users")!
    ) {
        self.session = session
        self.endpoint = endpoint
    }

    func userdata() async throws -> [UserDTO] {
        let (data, _) = try await session.data(from: endpoint)
        return try JSONDecoder().decode([UserDTO].self, from: data)
    }
}
