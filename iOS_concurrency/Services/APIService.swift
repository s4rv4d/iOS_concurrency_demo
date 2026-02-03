//
//  APIService.swift
//  iOS_concurrency
//
//  Created by Sarvad Shetty on 02/02/2026.
//

import Foundation


struct APIService {
    let urlString: String
    
    func getJSON<T: Decodable>(dateDecodingStrategy: JSONDecoder.DateDecodingStrategy = .deferredToDate,
                               keyDecodingStrategy: JSONDecoder.KeyDecodingStrategy = .useDefaultKeys,
                               completionHandler: @escaping (Result<T, APIError>) -> Void) {
        guard let url = URL(string: urlString) else {
            completionHandler(.failure(.invalidUrl))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
                completionHandler(.failure(.invalidResponseStatus))
                return
            }
            guard error == nil else {
                completionHandler(.failure(.dataTaskError))
                return
            }
            guard let data = data else {
                completionHandler(.failure(.corruptData))
                return
            }
            
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = dateDecodingStrategy
            decoder.keyDecodingStrategy = keyDecodingStrategy
            // try to decode
            do {
                let decodeData = try decoder.decode(T.self, from: data)
                completionHandler(.success(decodeData))
            } catch {
                completionHandler(.failure(.decodingError))
            }
        }.resume()
    }
}

enum APIError: Error {
    case invalidUrl
    case invalidResponseStatus
    case dataTaskError
    case corruptData
    case decodingError
}
