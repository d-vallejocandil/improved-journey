//
//  HomeViewController.swift
//  App4
//
//  Created by Turno Mananas on 04/12/2026.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore
import CoreLocation

class HomeViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    @IBOutlet weak var table: UITableView!
    var poi: [POI] = []
    var listener: ListenerRegistration? = nil
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.hidesBackButton = true
        table.dataSource = self
        table.delegate = self
        let logoutAction = UIAction(
            title: "Log Out",
            image: UIImage(systemName: "rectangle.portrait.and.arrow.right"),
            attributes: .destructive
        ) { _ in
            self.logout()
        }
        let menu = UIMenu(children: [
            logoutAction
        ])
        let menuButton = UIBarButtonItem(
            image: UIImage(systemName: "ellipsis"),
            menu: menu
        )
        navigationItem.rightBarButtonItem = menuButton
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
    func logout() {
        do {
            try Auth.auth().signOut()
        } catch {
            print(error.localizedDescription)
        }
        self.navigationController?.popToRootViewController(animated: true)
    }
    @IBAction func add(_ sender: Any) {
        let alertController = UIAlertController(title: "New POI", message: "Add new POI", preferredStyle: .alert)
        alertController.addTextField()
        let submitAction = UIAlertAction(title: "Add", style: .default) { [unowned alertController, unowned self] _ in
            let poi_name = alertController.textFields![0].text ?? ""
            let db = Firestore.firestore()
            let user = Auth.auth().currentUser!.uid
            do {
                let document = db.collection("poi").document()
                let location = random()
                let poi = POI(id: document.documentID, name: poi_name, user: user, latitude: location.latitude, longitude: location.longitude)
                try document.setData(from: poi)
            } catch {
                print(error.localizedDescription)
            }
        }
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
        alertController.addAction(submitAction)
        alertController.addAction(cancelAction)
        present(alertController, animated: true)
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
    func delete(poi: POI) {
        let db = Firestore.firestore()
        Task {
            do {
                try await db.collection("poi").document(poi.id).delete()
            } catch {
                print(error.localizedDescription)
            }
        }
    }
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let item = UIContextualAction(style: .destructive, title: "Delete") { [unowned self] (contextualAction, view, boolValue) in
            let item = self.poi[indexPath.row]
            self.delete(poi: item)
        }
        item.image = UIImage(systemName: "trash")
        let swipeActions = UISwipeActionsConfiguration(actions: [item])
        return swipeActions
    }
    func random() -> CLLocationCoordinate2D {
        let latitude = Double.random(in: 40.30...40.55)
        let longitude = Double.random(in: -3.85 ... -3.55)
        return CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let view_controller = segue.destination as! POIViewController
        let index = table.indexPathForSelectedRow!
        view_controller.poi = poi[index.row]
        table.deselectRow(at: index, animated: false)
    }
}
