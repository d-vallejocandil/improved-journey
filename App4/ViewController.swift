//
//  ViewController.swift
//  App4
//
//  Created by Turno Mananas on 02/12/2026.
//

import UIKit
import FirebaseAuth
import FirebaseCore
import GoogleSignIn

class ViewController: UIViewController {
    @IBOutlet weak var username: UITextField!
    @IBOutlet weak var password: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
        if let user = Auth.auth().currentUser {
            home()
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
            home()
        }
    }
    func home() {
        performSegue(withIdentifier: "home", sender: nil)
    }
    @IBAction func login_google(_ sender: Any) {
        guard let clientID = FirebaseApp.app()?.options.clientID else { return }
        let config = GIDConfiguration(clientID: clientID)
        GIDSignIn.sharedInstance.configuration = config
        GIDSignIn.sharedInstance.signIn(withPresenting: self) { result, error in
            if let error = error {
                print(error.localizedDescription)
                return
            }
            guard let user = result?.user,
                  let idToken = user.idToken?.tokenString
                    else {
                print("Cannot retrieve user token")
                return
            }
            let credential = GoogleAuthProvider.credential(withIDToken: idToken, accessToken: user.accessToken.tokenString)
            self.signIn(with: credential)
        }
    }
    func signIn(with credential: AuthCredential) {
        Auth.auth().signIn(with: credential) { [unowned self] result, error in
            if let error = error {
                print(error.localizedDescription)
                return
            }
            home()
        }
    }
}
