import Foundation

class PhoneNumberViewModel {
    
    var userModel: UserModel?
    
    // Define a closure to handle API responses
    var onApiResponse: ((Bool, String?) -> Void)?
    
    // Method to send OTP
    func sendOTP() {
        // Ensure the phone number is present
        guard let phoneNumber = userModel?.phoneNumber else {
            onApiResponse?(false, "Phone number not provided.")
            return
        }
        
        // Call the API to check if the phone number is registered
        checkPhoneNumberRegistered(phoneNumber: phoneNumber) { [weak self] success, message in
            // Call the closure to notify the result
            self?.onApiResponse?(success, message)
        }
    }

    // Actual API call to check if the phone number is registered
    private func checkPhoneNumberRegistered(phoneNumber: String, completion: @escaping (Bool, String?) -> Void) {
        // The real backend URL
        let checkUrl = "http://103.107.67.160:8003/employee/galaxy_login_or_signup"
        guard let url = URL(string: checkUrl) else {
            completion(false, "Invalid URL")
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        let requestBody: [String: Any] = ["mobile": phoneNumber]
        request.httpBody = try? JSONSerialization.data(withJSONObject: requestBody)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        // API call using URLSession
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(false, "Error: \(error.localizedDescription)")
                return
            }
            
            if let httpResponse = response as? HTTPURLResponse {
                print("HTTP Status Code: \(httpResponse.statusCode)")
            }
            
            if let data = data, let responseString = String(data: data, encoding: .utf8) {
                print("Response Data: \(responseString)")
            }
            
            guard let data = data, let json = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] else {
                completion(false, "Invalid response")
                return
            }
            
            // Extract the 'status' key from the response
            if let statusCode = json["status"] as? Int {
                switch statusCode {
                case 200:
                    completion(true, "Phone number is registered and OTP sent")
                    
                case 400:
                    let errorMessage = json["errors"] as? String ?? "Error"
                    completion(false, errorMessage) // Already registered on another device, etc.
                    
                case 404:
                    completion(false, "Phone number is not registered")
                    
                default:
                    completion(false, "Unexpected status code: \(statusCode)")
                }
            } else {
                completion(false, "Invalid response structure")
            }
            
        }.resume()

    }
}
