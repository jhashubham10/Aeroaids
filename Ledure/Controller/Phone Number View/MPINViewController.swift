import UIKit
import AppTrackingTransparency
import AdSupport
class MPINViewController: UIViewController, UITextFieldDelegate {

    // MARK: - IBOutlets for UI elements
    var phoneNumber = ""
    @IBOutlet weak var mpinTextField: UITextField! {
        didSet {
            mpinTextField.layer.cornerRadius = 10
        }
    }
    @IBOutlet weak var confirmMpinTextField: UITextField! {
        didSet {
            confirmMpinTextField.layer.cornerRadius = 10
        }
    }
    @IBOutlet weak var mpinLabel: UILabel!
    @IBOutlet weak var confirmMpinLabel: UILabel!
    @IBOutlet weak var MpinView: UIView! {
        didSet {
            MpinView.layer.cornerRadius = 20
        }
    }
    @IBOutlet weak var submitButton: UIButton! {
        didSet {
            submitButton.layer.cornerRadius = submitButton.frame.height / 2
        }
    }

    // MARK: - Properties
    private let viewModel = MPINViewModel()

    // MARK: - View Lifecycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        configureNavigationBar()
        bindViewModel()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        configureBackButton()
        //    let mpinManager = MpinManager()
        //        // Step 1: Create the login payload
        //        if let loginPayload = createLoginPayload() {
        //            // Convert to JSON Data
        //            do {
        //                let jsonData = try JSONSerialization.data(withJSONObject: loginPayload, options: [])
        //                let jsonString = String(data: jsonData, encoding: .utf8)
        //                print("Login Payload: \(jsonString ?? "")")
        //
        //                // Here you can send the payload if needed (e.g., to another API endpoint)
        //
        //            } catch {
        //                print("Error converting to JSON: \(error.localizedDescription)")
        //            }
        //        }
        //
        //        // Step 2: Fetch Galaxy Status
        //        fetchGalaxyStatus { result in
        //            switch result {
        //            case .success(let data):
        //                // Handle the received data and store the token
        //                self.handleGalaxyStatusResponse(data: data)
        //            case .failure(let error):
        //                // Handle the error
        //                print("Error fetching galaxy status: \(error.localizedDescription)")
        //            }
        //        }
        
        // Step 2: Fetch Galaxy Status
        // Example usage
        self.fetchGalaxyStatus { result in
            switch result {
            case .success(let data):
                // Handle the received data and store the token
                self.handleGalaxyStatusResponse(data: data)
            case .failure(let error):
                // Handle the error
                print("Error fetching galaxy status: \(error.localizedDescription)")
            }
        }
    }

    // MARK: - UI Setup
    private func setupUI() {
        mpinTextField.keyboardType = .numberPad
        confirmMpinTextField.keyboardType = .numberPad

        mpinTextField.delegate = self
        confirmMpinTextField.delegate = self

        addDoneButtonOnKeyboard()
        submitButton.addTarget(self, action: #selector(submitTapped), for: .touchUpInside)
    }

    // MARK: - Configure Navigation Bar
    private func configureNavigationBar() {
        navigationController?.navigationItem.title = ""
    }

    private func configureBackButton() {
        let backImage = UIImage(named: "ArrowBackwhiteButton")?.withRenderingMode(.alwaysOriginal)
        navigationItem.leftBarButtonItem = UIBarButtonItem(image: backImage, style: .plain, target: self, action: #selector(backButtonTapped))
    }

    @objc private func backButtonTapped() {
        navigationController?.popViewController(animated: true)
    }

    // MARK: - ViewModel Binding
    private func bindViewModel() {
        viewModel.isValid = { [weak self] isValid in
            DispatchQueue.main.async {
                isValid ? self?.showSuccessAlert() : self?.showErrorAlert()
            }
        }
    }

    // MARK: - Add Done Button on Keyboard
    private func addDoneButtonOnKeyboard() {
        let toolbar = UIToolbar()
        toolbar.sizeToFit()

        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(doneButtonTapped))
        toolbar.items = [doneButton]

        mpinTextField.inputAccessoryView = toolbar
        confirmMpinTextField.inputAccessoryView = toolbar
    }

    @objc private func doneButtonTapped() {
        view.endEditing(true)
    }

    // MARK: - Submit Button Action
    @objc private func submitTapped() {
        guard let mpin = mpinTextField.text, !mpin.isEmpty,
              let confirmMpin = confirmMpinTextField.text, !confirmMpin.isEmpty else {
            showAlert(title: "Error", message: "Please enter both MPIN and Confirm MPIN.")
            return
        }

        guard mpin == confirmMpin else {
            showAlert(title: "Error", message: "MPINs do not match.")
            return
        }

        // Update ViewModel with entered MPIN values
        viewModel.updateMPIN(mpin: mpin)
        viewModel.updateConfirmedMPIN(mpin: confirmMpin)

        // Save the MPIN through ViewModel
        viewModel.saveMPIN()
    }

    // MARK: - Alerts
    private func showSuccessAlert() {
        showAlert(title: "Success", message: "MPIN saved successfully!")
        KAppDelegate.setTabBarDashboard(selectInd: 2)
        
    }

    private func showErrorAlert() {
        let errorMessage = viewModel.errorMessage ?? "An unknown error occurred."
        showAlert(title: "Error", message: errorMessage)
    }

    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    // MARK: - UITextFieldDelegate Methods
    func textFieldDidBeginEditing(_ textField: UITextField) {
        textField.layer.borderColor = UIColor.green.cgColor
        textField.layer.borderWidth = 2.0

        if textField == confirmMpinTextField {
            confirmMpinLabel.textColor = UIColor.green
        } else {
            mpinLabel.textColor = UIColor.green
        }
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
        textField.layer.borderColor = UIColor.clear.cgColor
        textField.layer.borderWidth = 0.0

        mpinLabel.textColor = .black
        confirmMpinLabel.textColor = .black
    }
}

// Extension for MpinManager to include API and payload functions


// Extension for MpinManager to include API and payload functions
extension MPINViewController {
    
    // Function to fetch galaxy status from the API
    func fetchGalaxyStatus(completion: @escaping (Result<Data, Error>) -> Void) {
        // Define the URL
        guard let url = URL(string: "http://103.107.67.160:8003/employee/galaxy_status") else {
            completion(.failure(NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid URL"])))
            return
        }

        // Create a URL request
        var request = URLRequest(url: url)
        request.httpMethod = "POST" // Use POST method
        request.setValue("application/json", forHTTPHeaderField: "Content-Type") // Set content type to JSON

        // Create the login payload
        if let loginPayload = createLoginPayload() {
            do {
                // Convert the payload to JSON Data
                let jsonData = try JSONSerialization.data(withJSONObject: loginPayload, options: [])
                request.httpBody = jsonData // Set the request body
            } catch {
                completion(.failure(error))
                return
            }
        }

        // Create a URLSession data task
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            // Check for error
            if let error = error {
                completion(.failure(error))
                return
            }

            // Check for valid response
            guard let httpResponse = response as? HTTPURLResponse else {
                let responseError = NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid response"])
                completion(.failure(responseError))
                return
            }

            // Log the status code
            print("Response Status Code: \(httpResponse.statusCode)")

            // Check if the status code is in the success range
            guard (200...299).contains(httpResponse.statusCode) else {
                let responseError = NSError(domain: "", code: httpResponse.statusCode, userInfo: [NSLocalizedDescriptionKey: "Error with status code: \(httpResponse.statusCode)"])
                completion(.failure(responseError))
                return
            }

            // Check for valid data
            guard let data = data else {
                completion(.failure(NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "No data received"])))
                return
            }

            // Pass the received data to the completion handler
            completion(.success(data))
        }

        // Start the network request
        task.resume()
    }

    // Function to create the login payload
    func createLoginPayload() -> [String: Any]? {
        // Fetch SalesEmployeeCode from UserDefaults
        let salesEmployeeCode = UserDefaults.standard.string(forKey: "SalesEmployeeCode") ?? "-1"

        // Log the fetched SalesEmployeeCode for debugging
        print("Fetched SalesEmployeeCode: \(salesEmployeeCode)")

        // Check if SalesEmployeeCode is valid (you might want to add more logic here)
        if salesEmployeeCode.isEmpty {
            print("Error: Invalid SalesEmployeeCode.")
            return nil // Return nil or handle as needed
        }
        
        // Generate a unique device_id (UUID)
        let deviceId = UUID().uuidString
        
        // Get current timestamp
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd hh:mm a" // Format to match the specified format
        let currentTimestamp = dateFormatter.string(from: Date())
        
        // Create the payload dictionary
        let payload: [String: Any] = [
            "SalesEmployeeCode": salesEmployeeCode,
            "type": "login",
            "device_id": deviceId,
            "device_name": "galaxy", // static value
            "timestamp": currentTimestamp
        ]

        // Log the payload for debugging
        print("Login Payload: \(payload)")

        return payload
    }
    
    // Function to handle the API response and store the token in UserDefaults
    func handleGalaxyStatusResponse(data: Data) {
        do {
            // Decode the JSON response
            let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any]
            if let dataArray = json?["data"] as? [[String: Any]], let token = dataArray.first?["token"] as? String {
                // Save the token to UserDefaults
                UserDefaults.standard.set(token, forKey: "authToken")
                print("Token saved: \(token)")
            } else {
                print("Unexpected JSON format: \(String(data: data, encoding: .utf8) ?? "nil")")
            }
        } catch {
            print("Failed to decode JSON: \(error.localizedDescription)")
        }
    }
}

extension MPINViewController{
    
    func API_SETUSER_ACTIVE(){
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let currentDate = formatter.string(from: Date())

        var uniqueIdentifier1 = ""
        // Usage
        if let uniqueIdentifier = getUniqueDeviceIdentifier() {
            print("Unique Device Identifier: \(uniqueIdentifier)")
             uniqueIdentifier1 = uniqueIdentifier
        } else {
            print("Failed to retrieve unique identifier")
        }
        
        var requestDic = [String:Any]()
        requestDic = [
            "mobile":phoneNumber,
            "type": "login",
            "device_id": uniqueIdentifier1,
            "device_name": "dms",
            "timestamp": currentDate
        ]  as [String : Any]
        
        Debug.log("Req is  ==\(requestDic)")
        ServiceHelper.request(requestDic, method: .post, apiName: API_USER_ACTIVE_STATUS, hudType: .simple) {(result, error, code) in
            
            if result == nil{  AlertController.alert(title: "", message: "Something went wrong.");return}
            
            let responseDict = result as! [String:Any]
            let responseCode = responseDict.validatedValue("status", expected: 0 as AnyObject) as! Int
            let responseMessagefromServer = responseDict.validatedValue("message", expected: "" as AnyObject) as! String
            if responseCode == 200
            {
                
                Debug.log("Response  is  ==\(responseDict)")

                let imageDataDict:[String: Bool] = ["isForGotPIN": false]
                
                let resultsTempDict = responseDict.validatedValue("data", expected: [[:]] as AnyObject) as! [[String : Any]]

                let tokenData = resultsTempDict[0].validatedValue("token", expected: "" as AnyObject) as! String
                            
                UserDefaults.standard.set(tokenData, forKey: "tokenData")
                print("Token data is == \(tokenData)")
                
                UserDefaults.standard.set(self.confirmMpinTextField.text, forKey: "PINVALUE")
                UserDefaults.standard.synchronize()
                NotificationCenter.default.post(name: NSNotification.Name(rawValue: "UpdateHomeScreenAfterPINVerification") , object: nil, userInfo: imageDataDict)
                self.dismiss(animated: true)
            }
            else
            {
                AlertController.alert(message: responseMessagefromServer)
            }
        }
    }
    
    
    
    func getUniqueDeviceIdentifier() -> String? {
        guard let vendorIdentifier = UIDevice.current.identifierForVendor?.uuidString else {
            return nil
        }

        if #available(iOS 14, *) {
            // Use AppTrackingTransparency to check tracking authorization status
            let trackingAuthorizationStatus = ATTrackingManager.trackingAuthorizationStatus
            if trackingAuthorizationStatus == .authorized || trackingAuthorizationStatus == .notDetermined {
                // If tracking is authorized or not determined, use the advertising identifier
                let advertisingIdentifier = ASIdentifierManager.shared().advertisingIdentifier.uuidString
                return vendorIdentifier + advertisingIdentifier
            }
        } else {
            // For iOS versions prior to iOS 14, just use the vendor identifier
            return vendorIdentifier
        }
        
        return vendorIdentifier
    }
    
}
