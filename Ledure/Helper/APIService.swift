//
//  APIService.swift
//  ledure
//
//  Created by ANSOLUTIONS on 14/10/24.
//


import Foundation

class APIService {
    static let shared = APIService()
    
    private init() {}
    
    func fetchTermsAndConditions(completion: @escaping (Result<[TermsCondition], Error>) -> Void) {
        guard let url = URL(string: "http://103.107.67.160:8003/appsetting/dms_all_termcondition") else {
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "Invalid Data", code: 0, userInfo: nil)))
                return
            }

            do {
                let response = try JSONDecoder().decode(APIResponse.self, from: data)
                completion(.success(response.data))
            } catch {
                completion(.failure(error))
            }
        }
        task.resume()
    }
}

// MARK: - API Response Models

struct APIResponse: Codable {
    let message: String
    let status: Int
    let data: [TermsCondition]
}

struct TermsCondition: Codable {
    let id: Int
    let description: String
}
