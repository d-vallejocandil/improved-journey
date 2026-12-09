//
//  HomeViewController.swift
//  App4
//
//  Created by Turno Mananas on 04/12/2026.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore

class HomeViewController: UIViewController, UITableViewDataSource {
    @IBOutlet weak var table: UITableView!
    var poi: [POI] = []
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true
        table.dataSource = self
    }
    @IBAction func logout(_ sender: Any) {
        do {
            try Auth.auth().signOut()
        } catch {
            print(error.localizedDescription)
        }
        self.navigationController?.popToRootViewController(animated: true)
    }
    @IBAction func add(_ sender: Any) {
        let db = Firestore.firestore()
        let user = Auth.auth().currentUser!.uid
        do {
            let document = db.collection("poi").document()
            let poi = POI(id: document.documentID, name: "DEMO", user: user)
            try document.setData(from: poi)
        } catch {
            print(error.localizedDescription)
        }
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        poi.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "poi", for: indexPath) as! POITableViewCell
        let poi = poi[indexPath.row]
        cell.render(poi: poi)
        return cell
    }
    func update() {
        let db = Firestore.firestore()
        let user = Auth.auth().currentUser!.uid
        var poi: [POI] = []
        Task {
            let documents = try await db.collection("poi").whereField("user", isEqualTo: user).getDocuments().documents
            do {
                for document in documents {
                    try poi.append(document.data(as: POI.self))
                }
            } catch {
                print(error.localizedDescription)
            }
        }
        DispatchQueue.main.async {
            self.poi = poi
            self.table.reloadData()
        }
    }
}
