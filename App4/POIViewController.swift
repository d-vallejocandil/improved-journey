//
//  POIViewController.swift
//  App4
//
//  Created by Turno Mananas on 10/12/2026.
//

import UIKit
import MapKit
import CoreLocation

class POIViewController: UIViewController {
    var poi: POI!
    let mapView = MKMapView()
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = poi.name
        mapView.frame = view.bounds
        mapView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(mapView)
        let location = CLLocationCoordinate2D(latitude: poi.latitude, longitude: poi.longitude)
        let annotation = MKPointAnnotation()
        annotation.coordinate = location
        annotation.title = poi.name
        mapView.addAnnotation(annotation)
        let region = MKCoordinateRegion(center: location, latitudinalMeters: 1000, longitudinalMeters: 1000)
        mapView.setRegion(region, animated: true)
    }
}
