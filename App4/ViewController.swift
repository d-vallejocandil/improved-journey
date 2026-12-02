//
//  ViewController.swift
//  App4
//
//  Created by Turno Mananas on 02/12/2026.
//

import UIKit
import FirebaseAuth

class ViewController: UIViewController {
    @IBOutlet weak var username: UITextField!
    @IBOutlet weak var password: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    @IBAction func login(_ sender: Any) {
        let username = username.text ?? ""
        let password = password.text ?? ""
        Auth.auth().signIn(withEmail: username, password: password) { [weak self] authResult, error in
            guard let strongSelf = self else { return }
            if let error = error {
                print(error.localizedDescription)
                return
            }
            print("Log In OK")
        }
    }
}

