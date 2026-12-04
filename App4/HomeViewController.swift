//
//  HomeViewController.swift
//  App4
//
//  Created by Turno Mananas on 04/12/2026.
//

import UIKit
import FirebaseAuth

class HomeViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true
    }
    @IBAction func logout(_ sender: Any) {
        do {
            try Auth.auth().signOut()
        } catch {
            print(error.localizedDescription)
        }
        self.navigationController?.popToRootViewController(animated: true)
    }
}
