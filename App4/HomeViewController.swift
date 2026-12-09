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
    var listener: ListenerRegistration? = nil
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true
        table.dataSource = self
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        update()
    }
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        listener?.remove()
        listener = nil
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
        let listener = db.collection("poi").whereField("user", isEqualTo: user).addSnapshotListener { querySnapshot, error in
            guard let documents = querySnapshot?.documents else {
                print(error?.localizedDescription)
                return
            }
            var poi: [POI] = []
            do {
                for document in documents {
                    let item = try document.data(as: POI.self)
                    poi.append(item)
                }
            } catch {
                print(error.localizedDescription)
            }
            self.poi = poi
            self.table.reloadData()
        }
        self.listener = listener
    }
}
