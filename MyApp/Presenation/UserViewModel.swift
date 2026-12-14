//
//  UserViewModel.swift
//  MyApp
//
//  Created by Rushikesh Sawant on 10/12/26.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class UserViewModel: ObservableObject {
    
    @Published var user: [UserModel] = []
    @Published var errorMsg = String()
    
    private let usecase: GetUserDataUsecaseProtocol
    
    init(usecase: GetUserDataUsecaseProtocol) {
        self.usecase = usecase
    }
    
    func dispalyData() async {
        do {
            user = try await usecase.executeData()
            print(user)
        }catch {
            errorMsg = error.localizedDescription
            print(errorMsg)
        }
        
    }
    
}
