import Foundation

class MPINViewModel {
    private let userDefaultsKey = "UserMPIN"
    private let salesEmployeeCodeKey = "SalesEmployeeCode"
    private let tokenKey = "UserToken"
    
    var mpin: String = ""
    var confirmedMpin: String = ""
    var isValid: ((Bool) -> Void)?
    var errorMessage: String?

    // Update MPIN from View
    func updateMPIN(mpin: String) {
        self.mpin = mpin
    }

    // Update Confirmed MPIN from View
    func updateConfirmedMPIN(mpin: String) {
        self.confirmedMpin = mpin
    }

    // Validate and save MPIN
    func saveMPIN() {
        guard !mpin.isEmpty else {
            errorMessage = "MPIN cannot be empty."
            isValid?(false)
            return
        }
        
        guard mpin.count == 4 else {
            errorMessage = "MPIN must be 4 digits."
            isValid?(false)
            return
        }
        
        guard mpin == confirmedMpin else {
            errorMessage = "MPIN and Confirmed MPIN do not match."
            isValid?(false)
            return
        }
        
        // Save MPIN to UserDefaults
        UserDefaults.standard.set(mpin, forKey: userDefaultsKey)
        isValid?(true)
    }

    // Verify OTP and navigate to MPIN screen
    func verifyOTP(phoneNumber: String, otp: String) {
        guard otp.count == 4 else {
            errorMessage = "Please enter a valid 4-digit OTP."
            isValid?(false)
            return
        }

        makeVerifyOTPRequest(phoneNumber: phoneNumber, otp: otp)
    }

    // API Call to verify OTP
    private func makeVerifyOTPRequest(phoneNumber: String, otp: String) {
        guard let url = URL(string: "http://103.107.67.160:8003/employee/galaxy_verify_otp") else {
            handleError("Invalid URL.")
            return
        }

        let body: [String: Any] = [
            "mobile": phoneNumber,
            "OTP": otp
        ]

        APIClient.shared.request(url: url, body: body) { [weak self] (result: Result<Data, Error>) in
            switch result {
            case .success(let data):
                self?.handleVerifyResponse(data)
            case .failure(let error):
                self?.handleError(error.localizedDescription)
            }
        }
    }

    // Handle the response from the verify OTP API
    private func handleVerifyResponse(_ data: Data) {
        do {
            let jsonResponse = try JSONDecoder().decode(OTPAPIResponse.self, from: data)

            if jsonResponse.status == 200 && jsonResponse.message == "Successful" {
                // Save Sales Employee Code to UserDefaults
                if let salesEmployeeCode = jsonResponse.data.first?.SalesEmployeeCode {
                    saveSalesEmployeeCode(salesEmployeeCode)
                    // Call status API
                    callStatusAPI(salesEmployeeCode: salesEmployeeCode)
                }
                DispatchQueue.main.async {
                    self.isValid?(true) // OTP verified successfully
                }
            } else {
                handleError(jsonResponse.message ?? "OTP verification failed.")
            }
        } catch {
            handleError("Failed to decode response: \(error.localizedDescription)")
        }
    }

    // Save Sales Employee Code to UserDefaults
    private func saveSalesEmployeeCode(_ code: String) {
        UserDefaults.standard.set(code, forKey: salesEmployeeCodeKey)
    }

    // Call the status API
    private func callStatusAPI(salesEmployeeCode: String) {
        guard let url = URL(string: "http://103.107.67.160:8003/employee/galaxy_status") else {
            handleError("Invalid URL.")
            return
        }

        let timestamp = getCurrentTimestamp()

        let body: [String: Any] = [
            "SalesEmployeeCode": salesEmployeeCode,
            "type": "login",
            "device_id": "qwertyuiop", // Example static value
            "device_name": "galaxy", // Static value
            "timestamp": timestamp
        ]

        APIClient.shared.request(url: url, body: body) { [weak self] (result: Result<Data, Error>) in
            switch result {
            case .success(let data):
                self?.handleStatusResponse(data)
            case .failure(let error):
                self?.handleError(error.localizedDescription)
            }
        }
    }

    // Handle the response from the status API
    private func handleStatusResponse(_ data: Data) {
        do {
            let statusResponse = try JSONDecoder().decode(StatusAPIResponse.self, from: data)

            if let token = statusResponse.data.first?.token {
                saveUserToken(token)
            }
            DispatchQueue.main.async {
                self.isValid?(true) // Status API call was successful
            }
        } catch {
            handleError("Failed to decode status response: \(error.localizedDescription)")
        }
    }

    // Save the token to UserDefaults
    private func saveUserToken(_ token: String) {
        UserDefaults.standard.set(token, forKey: tokenKey)
    }

    // Get current timestamp
    private func getCurrentTimestamp() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        return dateFormatter.string(from: Date())
    }

    // Function to handle errors and update the view
    private func handleError(_ message: String) {
        errorMessage = message
        DispatchQueue.main.async {
            self.isValid?(false)
        }
    }
}

// Define the APIResponse model based on your API response structure
struct OTPAPIResponse2: Codable {
    let message: String
    let status: Int
    let data: [SalesEmployee]
}

struct SalesCodeEmployee: Codable {
    let SalesEmployeeCode: String
}

// Define the Status API response model
struct StatusAPIResponse: Codable {
    let message: String
    let status: Int
    let data: [StatusData]
}

struct StatusData: Codable {
    let token: String
}
