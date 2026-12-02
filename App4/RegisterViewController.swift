//
//  RegisterViewController.swift
//  App4
//
//  Created by Turno Mananas on 02/12/2026.
//

import UIKit
import FirebaseAuth

class RegisterViewController: UIViewController {
    @IBOutlet weak var username: UITextField!
    @IBOutlet weak var password: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    @IBAction func register(_ sender: Any) {
        let username = username.text ?? ""
        let password = password.text ?? ""
        Auth.auth().createUser(withEmail: username, password: password) { authResult, error in
            if let error = error {
                print(error.localizedDescription)
                return
            }
            print("Register OK")
        }
    }
}
