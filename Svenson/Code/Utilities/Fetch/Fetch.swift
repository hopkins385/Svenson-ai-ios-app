//
//  Fetch.swift
//  Svenson
//
//  Created by Sven Stadhouders on 26.12.23.
//

import Foundation

enum HTTPMethod: String {
    case get
    case put
    case delete
    case post
}

final class Fetch<Parameters: Encodable, Model: Decodable> {
    
    static func call(
        scheme: String = ConfigService.shared.scheme,
        host: String = ConfigService.shared.host,
        port: Int = ConfigService.shared.port,
        path: String,
        method: HTTPMethod,
        parameters: Parameters? = nil,
        completion: @escaping CompletionHandler,
        failure: @escaping ErrorHandler
    ) {
        
        if !NetworkMonitor.shared.isReachable {
            return failure(.noInternet)
        }
               
        var components = URLComponents()
        components.scheme = scheme
        components.host = host
        components.port = port
        components.path = path
        
        guard let url = components.url else {
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        
        if let parameters = parameters {
            request.httpBody = try? JSONEncoder().encode(parameters)
        }
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            
            if let error = error {
                failure(.invalidResponse)
                return
            }
            
            guard let response = response as? HTTPURLResponse else {
                failure(.invalidResponse)
                return
            }
            
            guard let data = data else {
                failure(.invalidResponse)
                return
            }
            
            completion(data)
            
        }
        task.resume()
    }
}
