import Foundation
import XCTest
@testable import MyApp

final class APIManagerTests: XCTestCase {
    
    var sut: APIManager!
    var session: URLSession!
    
    override func setUp() {
        super.setUp()
        
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [MockURLProtocol.self]
        
        session = URLSession(configuration: configuration)
        
        sut = APIManager(session: session)
        
        MockURLProtocol.mockData = nil
        MockURLProtocol.mockError = nil
        MockURLProtocol.statusCode = 200
    }
    
    override func tearDown() {
        session.invalidateAndCancel()
        
        sut = nil
        session = nil
        
        MockURLProtocol.mockData = nil
        MockURLProtocol.mockError = nil
        
        super.tearDown()
    }
    
    //MARK: Success data
    @MainActor
    func testGetUserDataSuccess() async throws {
        //arrang
        let json =
        #"[{"id": 1,"name": "Leanne Graham","username": "Bret","email": "Sincere@april.biz","address": { "street": "Kulas Light","suite": "Apt. 556","city": "Gwenborough","zipcode": "92998-3874","geo": {"lat": "-37.3159","lng": "81.1496" }},"phone": "1-770-736-8031 x56442","website": "hildegard.org","company": {"name": "Romaguera-Crona","catchPhrase": "Multi-layered client-server neural-net","bs": "harness real-time e-markets"}}]"#
        
        
        MockURLProtocol.mockData = Data(json.utf8)
        
        //Act
        let users = try await sut.userdata()
        
        //Assert
        XCTAssertEqual(users.count,1)
        XCTAssertEqual(users.first?.id,1)
        XCTAssertEqual(users.first?.name,"Leanne Graham")
    }
}
