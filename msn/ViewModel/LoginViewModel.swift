//
//  LoginViewModel.swift
//  msn
//
//  Created by Luan Lima on 06/06/26.
//

import Foundation
import Observation

@Observable
class LoginViewModel {
  var email: String = ""
  var password: String = ""
  var rememberMe: Bool = false
  var selectedStatus: MSNStatus = .available

  var isLoading: Bool = false
  var errorMessage: String? = nil

  var isFormValid: Bool {
    !email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && password.count >= 4
  }

  func login(onSuccess: @escaping () -> Void) {
    guard isFormValid else { return }

    isLoading = true
    errorMessage = nil

    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
      self.isLoading = false

      if self.email.contains("@") {
        onSuccess()
      } else {
        self.errorMessage = "Invalid email or password, Please try again."
      }
    }
  }

}
