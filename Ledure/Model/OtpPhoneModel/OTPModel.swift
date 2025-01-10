//
//  OTPModel.swift
//  ledure
//
//  Created by ANSOLUTIONS on 11/10/24.
//


struct OTPModel {
    func validateOTP(_ otp: String) -> Bool {
        return otp.count == 4 && otp.allSatisfy { $0.isNumber }
    }
}
