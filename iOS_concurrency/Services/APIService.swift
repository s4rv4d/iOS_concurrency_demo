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
                 keyDecodingStrategy: JSONDecoder.KeyDecodingStrategy = .useDefaultKeys) async  throws -> T {
        guard let url = URL(string: urlString) else {
            throw APIError.invalidUrl
        }
        
        do {
            let (data, response) = try await  URLSession.shared.data(from: url)
            
            guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
                throw APIError.invalidResponseStatus
            }
            
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = dateDecodingStrategy
            decoder.keyDecodingStrategy = keyDecodingStrategy
            
            do {
                let decodeData = try decoder.decode(T.self, from: data)
                return decodeData
            } catch {
                throw APIError.decodingError(error.localizedDescription)
            }
            
        } catch {
            throw APIError.dataTaskError(error.localizedDescription)
        }
    }
    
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
                completionHandler(.failure(.dataTaskError(error!.localizedDescription)))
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
                completionHandler(.failure(.decodingError(error.localizedDescription)))
            }
        }.resume()
    }
}

enum APIError: Error, LocalizedError {
    case invalidUrl
    case invalidResponseStatus
    case dataTaskError(String)
    case corruptData
    case decodingError(String)
    
    var errorDescription: String? {
        switch self {
        case .invalidUrl:
            return NSLocalizedString("The endpoint is invalid", comment: "")
        case .invalidResponseStatus:
            return NSLocalizedString("Failed to get valid response", comment: "")
        case .dataTaskError(let string):
            return string
        case .corruptData:
            return NSLocalizedString("Data is corrupted", comment: "")
        case .decodingError(let string):
            return string
        }
    }
}
