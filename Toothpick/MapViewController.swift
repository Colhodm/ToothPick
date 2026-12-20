//
//  GMaps.swift
//  Toothpick
//
//  Created by ananya mukerjee on 9/19/18.
//  Copyright © 2018 Cheney. All rights reserved.
//


import UIKit
import GoogleMaps
import GooglePlaces

class MapViewController: UIViewController  {
        //var currentLocation: CLLocation?
        //var zoomLevel: Float = 15.0
    @IBOutlet weak var mapView: GMSMapView!
    
    @IBOutlet weak var directions: UIButton!
    var locationManager = CLLocationManager()
    var selectedPlace: GooglePlaces.GMSPlace?
    
    @objc func pressButton(_ button: UIButton) {
        guard let place = selectedPlace else { return }
        var components = URLComponents(string: "https://www.google.com/maps/dir/")!
        components.queryItems = [
            URLQueryItem(name: "api", value: "1"),
            URLQueryItem(name: "destination", value: place.formattedAddress ?? place.name),
            URLQueryItem(name: "destination_place_id", value: place.placeID)
        ]
        guard let url = components.url else { return }
        UIApplication.shared.open(url)
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Think about how to fix map stuff like being able to zoom in
        locationManager.requestWhenInUseAuthorization()
        locationManager.delegate = self
        guard let position = selectedPlace?.coordinate else { return }
        let marker = GMSMarker(position: position)
        marker.title = selectedPlace?.name
        marker.map = mapView
        //Create a path
        let path = GMSMutablePath()
        
        //for each point you need, add it to your path
        path.add(position)
        if let current = locationManager.location {
            path.add(current.coordinate)
            mapView?.isMyLocationEnabled = true
        }
        //Update your mapView with path
        let mapBounds = GMSCoordinateBounds(path: path)
        let cameraUpdate = GMSCameraUpdate.fit(mapBounds)
        mapView.moveCamera(cameraUpdate)
        locationManager.startUpdatingLocation()
        directions.addTarget(self, action: #selector(pressButton(_:)), for: .touchUpInside)


    }
}




    // Delegates to handle events for the location manager.
    extension MapViewController: CLLocationManagerDelegate {
        func locationManager(_ manager: CLLocationManager,
                             didFailWithError error: Error){
            print("I FAILED")
            print(error)
            return
        }
        func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
            guard let location = locations.first else {
                return
            }
            guard let position = selectedPlace?.coordinate else {
                return
            }
            let path = GMSMutablePath()
            //for each point you need, add it to your path
            path.add(position)
            path.add(location.coordinate)
            mapView?.isMyLocationEnabled = true
            //Update your mapView with path
            let mapBounds = GMSCoordinateBounds(path: path)
            let cameraUpdate = GMSCameraUpdate.fit(mapBounds)
            mapView.moveCamera(cameraUpdate)
            return
        }

}
