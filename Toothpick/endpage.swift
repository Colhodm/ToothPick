//
//  endpage.swift
//  Toothpick
//
//  Created by ananya mukerjee on 9/13/18.
//  Copyright © 2018 Cheney. All rights reserved.
//

import UIKit
import GooglePlaces

class endpage: UIViewController {
    var done = false
    @IBAction func indicator(_ sender: Any) {
        done = true
    }
    @IBOutlet weak var restChoice: UILabel!
    @IBOutlet weak var googleMaps: UIButton!
    var distance: Int!
    var numPeople: Int!
    var myPlacesSoFar = [GooglePlaces.GMSPlace]()
    var selectedPlace = 0

 
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
        if let index = myPlacesSoFar.indices.randomElement() {
            selectedPlace = index
            restChoice.text = myPlacesSoFar[index].name
        } else {
            restChoice.text = "No restaurants were picked"
        }
    }
    override func shouldPerformSegue(withIdentifier identifier: String, sender: Any?) -> Bool {
        return !myPlacesSoFar.isEmpty
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?)
    {
        if let vc = segue.destination as? MapViewController
        {
            vc.selectedPlace = myPlacesSoFar[selectedPlace]
            
        }
    }
 
    @IBAction func GoogleMapsActivation(_ sender: Any) {
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    
}
