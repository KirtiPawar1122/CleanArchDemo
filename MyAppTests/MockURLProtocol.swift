//
//  MockURLProtocol.swift
//  MyAppTests
//
//  Created by Rushikesh Sawant on 14/12/26.
//

import XCTest
import Foundation

final class MockURLProtocol: URLProtocol {
    
    static var mockData: Data?
    static var mockError: Error?
    static var statusCode = 200
    
    override class func canInit(with request: URLRequest) -> Bool {
        return true
    }
    
    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        return request
    }

    
    override func startLoading() {
        if let error = Self.mockError {
            client?.urlProtocol(self, didFailWithError: error)
            return
        }

        guard
            let url = request.url,
            let data = Self.mockData,
            let response = HTTPURLResponse(
                url: url,
                statusCode: Self.statusCode,
                httpVersion: nil,
                headerFields: nil
            )
        else {
            client?.urlProtocol(self, didFailWithError: URLError(.badServerResponse))
            return
        }

        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: data)
        client?.urlProtocolDidFinishLoading(self)
    }

}
