//
//  APIClient.swift
//  ledure
//
//  Created by ANSOLUTIONS on 15/10/24.
//


import Foundation

class APIClient {

    // Singleton instance for easy access
    static let shared = APIClient()

    private init() {}

    // Generic function to make API requests
    func request<T: Codable>(
        url: URL,
        method: String = "POST",
        body: [String: Any]? = nil,
        completion: @escaping (Result<T, Error>) -> Void
    ) {
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        if let body = body {
            request.httpBody = try? JSONSerialization.data(withJSONObject: body, options: [])
        }

        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            // Check for error
            if let error = error {
                completion(.failure(error))
                return
            }

            // Check for valid response
            guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
                let statusCode = (response as? HTTPURLResponse)?.statusCode ?? 0
                let errorMessage = "Request failed with status code: \(statusCode)"
                completion(.failure(NSError(domain: "", code: statusCode, userInfo: [NSLocalizedDescriptionKey: errorMessage])))
                return
            }

            // Parse JSON response
            guard let data = data else {
                completion(.failure(NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "No data received."])))
                return
            }

            do {
                let decodedResponse = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decodedResponse))
            } catch {
                completion(.failure(error))
            }
        }
        task.resume()
    }
}
