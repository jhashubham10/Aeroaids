import Foundation

class OTPViewModel {
    
    var otp: String = ""
    var phoneNumber: String?
    var isValid: ((Bool) -> Void)?
    var errorMessage: String?

    // Update OTP from View
    func updateOTP(otp: String) {
        self.otp = otp
    }

    // API Call to verify OTP
    func verifyOTP() {
        guard let phoneNumber = phoneNumber else {
            errorMessage = "Phone number is missing."
            DispatchQueue.main.async {
                self.isValid?(false)
            }
            return
        }

        guard otp.count == 4 else {
            errorMessage = "Please enter a valid 4-digit OTP."
            DispatchQueue.main.async {
                self.isValid?(false)
            }
            return
        }

        // Create URL
        guard let url = URL(string: "http://103.107.67.160:8003/employee/galaxy_verify_otp") else {
            errorMessage = "Invalid URL."
            DispatchQueue.main.async {
                self.isValid?(false)
            }
            return
        }

        // Prepare the request body
        let body: [String: Any] = [
            "mobile": phoneNumber,
            "OTP": otp
        ]

        // Create a URLRequest
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        // Convert the body to JSON data
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: body, options: [])
        } catch {
            errorMessage = "Error in creating request body: \(error.localizedDescription)"
            DispatchQueue.main.async {
                self.isValid?(false)
            }
            return
        }

        // Perform the network request
        let task = URLSession.shared.dataTask(with: request) { [weak self] data, response, error in
            if let error = error {
                self?.errorMessage = error.localizedDescription
                DispatchQueue.main.async {
                    self?.isValid?(false)
                }
                return
            }

            guard let data = data else {
                self?.errorMessage = "No data received."
                DispatchQueue.main.async {
                    self?.isValid?(false)
                }
                return
            }

            do {
                // Decode the response
                let jsonResponse = try JSONDecoder().decode(OTPAPIResponse.self, from: data)

                // Check the status code and message
                if jsonResponse.status == 200 && jsonResponse.message == "Successful" {
                    UserDefaults.standard.set(jsonResponse.data.first?.SalesEmployeeCode, forKey: "SalesEmployeeCode")
                    DispatchQueue.main.async {
                        self?.isValid?(true) // OTP verified successfully
                    }
                } else {
                    self?.errorMessage = jsonResponse.message
                    DispatchQueue.main.async {
                        self?.isValid?(false)
                    }
                }
            } catch {
                self?.errorMessage = "Failed to decode response: \(error.localizedDescription)"
                DispatchQueue.main.async {
                    self?.isValid?(false)
                }
            }
        }
        task.resume() // Start the network request
    }
}

// Define the APIResponse model based on your API response structure
struct OTPAPIResponse: Codable {
    let message: String
    let status: Int
    let data: [SalesEmployee] // Array of SalesEmployee, if applicable
    let errors: String?
}

struct SalesEmployee: Codable {
    let SalesEmployeeCode: String
}
