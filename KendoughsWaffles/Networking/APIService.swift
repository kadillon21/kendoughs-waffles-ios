//
//  APIService.swift
//  KendoughsWaffles
//
//  Created by Kendall Dillon on 5/26/26.
//

import Foundation

// Handles all network calls to the Ken-dough's Waffles Spring Boot API
class APIService {
    
    // Base URL for the Spring Boot backend
    static let baseURL = "http://localhost:8080"
    
    // MARK: GET Endpoints
    
    static func fetchDrinks(completion: @escaping (Result<[Drink], Error>) -> Void) {
        fetch("/api/menu/drinks", completion: completion)
    }

    static func fetchSides(completion: @escaping (Result<[Side], Error>) -> Void) {
        fetch("/api/menu/sides", completion: completion)
    }

    static func fetchToppings(completion: @escaping (Result<[Topping], Error>) -> Void) {
        fetch("/api/menu/toppings", completion: completion)
    }

    static func fetchWaffleTypes(completion: @escaping (Result<[WaffleType], Error>) -> Void) {
        fetch("/api/menu/waffle-types", completion: completion)
    }

    static func fetchWaffleSizes(completion: @escaping (Result<[WaffleSize], Error>) -> Void) {
        fetch("/api/menu/waffle-sizes", completion: completion)
    }
    
    // MARK: - Generic GET helper
    private static func fetch<T: Decodable>(_ endpoint: String, completion: @escaping (Result<T, Error>) -> Void) {
        guard let url = URL(string: baseURL + endpoint) else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else { return }
            
            do {
                let decoded = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
    
    static func submitOrder(_ order: Order, completion: @escaping (Result<Int, Error>) -> Void) {
        guard let url = URL(string: baseURL + "/api/order/submit") else { return }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        // Build the JSON body to match what Java expects
        let body: [String: Any] = [
            "total": order.total,
            "items": order.items.map { [
                "name": $0.name,
                "price": $0.price,
                "description": $0.description
            ]}
        ]
        
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data,
                  let orderNumber = Int(String(data: data, encoding: .utf8) ?? "") else { return }
            completion(.success(orderNumber))
        }.resume()
    }
}

