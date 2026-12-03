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
        if Auth.auth().currentUser != nil {
            performSegue(withIdentifier: "home", sender: nil)
        }
    }
    @IBAction func login(_ sender: Any) {
        let username = username.text ?? ""
        let password = password.text ?? ""
        Auth.auth().signIn(withEmail: username, password: password) { [unowned self] authResult, error in
            if let error = error {
                print(error.localizedDescription)
                return
            }
            performSegue(withIdentifier: "home", sender: nil)
        }
    }
}

