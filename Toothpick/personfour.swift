//
//  personthree.swift
//  Toothpick
//
//  Created by ananya mukerjee on 9/20/18.
//  Copyright © 2018 Cheney. All rights reserved.
//

import UIKit
import GooglePlaces
class personfour: UIViewController, UITextFieldDelegate {
    
    @IBOutlet weak var myOptions: UITableView!
    @IBOutlet weak var personFourText: UITextField!
    var distance: Int!
    var numPeople: Int!

    
    var placesClient: GMSPlacesClient!
    var locationManager = CLLocationManager()
    var myArray = [String]()
    var querylen = 4
    var myPlacesSoFar = [GooglePlaces.GMSPlace]()
    var placeIDs = [String: String]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.personFourText.delegate = self
        self.locationManager.delegate = self
        self.placesClient = GMSPlacesClient.shared()
        self.locationManager.requestWhenInUseAuthorization()
        self.locationManager.startUpdatingLocation()
        self.myOptions.delegate = self
        self.myOptions.dataSource = self
        self.myOptions.isScrollEnabled = true;
        self.myOptions.isHidden = true;
        personFourText.addTarget(self, action: #selector(searchRecords(textField:)), for: .editingChanged)


        // Do any additional setup after loading the view.
    }
    @objc func searchRecords(textField:UITextField){
        if personFourText.text!.count >= 4 {
            if personFourText.text!.count == 4{
                placeAutocomplete()
            }
            if self.querylen <= personFourText.text!.count{
                filterArray()
            } else {
                placeAutocomplete()
                
            }
            self.myOptions.reloadData()
            myOptions.isHidden = false;
        } else {
            myOptions.isHidden = true;
        }
        
    }
    func filterArray(){
        var temp = [String]()
        for restaurant in myArray{
            if restaurant.contains(personFourText.text!){
                temp.append(restaurant)
            }
        }
        self.myArray = temp
        self.querylen = personFourText.text!.count
        
    }
    func placeAutocomplete() {
        let filter = GMSAutocompleteFilter()
        filter.types = [kGMSPlaceTypeEstablishment]
        let request = GMSAutocompleteRequest(query: personFourText.text ?? "")
        request.filter = filter
        placesClient.fetchAutocompleteSuggestions(from: request, callback: { (results, error) in
            if let error = error {
                print("Autocomplete error \(error)")
                return
            }
            guard let results = results else { return }
            self.myArray = [String]()
            for result in results {
                guard let suggestion = result.placeSuggestion else { continue }
                let name = suggestion.attributedPrimaryText.string
                self.myArray.append(name)
                self.placeIDs[name] = suggestion.placeID
            }
            self.myOptions.reloadData()
        })
    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {   //delegate method
        textField.resignFirstResponder()
        return true
    }
    
    @IBAction func toTap(_ sender: Any) {
    if numPeople! > 4  {
            /*Use the Identifier you given in story Board*/
            self.performSegue(withIdentifier: "personfourtopersonfive", sender: self)
            
        } else {
            /*Use the Identifier you given in story Board*/
            self.performSegue(withIdentifier: "personfourtoend", sender: self)
        }
    }
    
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?)
    {
        if let vc = segue.destination as? landingpage
        {
            vc.distance = distance
            vc.numPeople = numPeople

            vc.myPlacesSoFar = self.myPlacesSoFar

        } else if let vc = segue.destination as? personfive{
            vc.distance = distance
            vc.numPeople = numPeople
            vc.myPlacesSoFar = self.myPlacesSoFar

        }
    }

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destinationViewController.
        // Pass the selected object to the new view controller.
    }
    */

}

extension personfour: UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return myArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let temp = "myArray"
        var cell = tableView.dequeueReusableCell(withIdentifier: temp)
        if cell == nil{
            cell = UITableViewCell(style: .default, reuseIdentifier: temp)
        }
        // FIX ME INDEX OUT OF RANGE ERROR
        cell?.textLabel?.text = myArray[indexPath.row]
        return cell!
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let name = myArray[indexPath.row]
        personFourText.text = name
        myOptions.isHidden = true
        guard let placeID = placeIDs[name] else { return }
        let properties = [GMSPlaceProperty.name, .placeID, .coordinate, .formattedAddress].map { $0.rawValue }
        let request = GMSFetchPlaceRequest(placeID: placeID, placeProperties: properties, sessionToken: nil)
        placesClient.fetchPlace(with: request, callback: { (place, error) in
            if let error = error {
                print("Fetch place error: \(error.localizedDescription)")
                return
            }
            if let place = place {
                self.myPlacesSoFar.append(place)
            }
        })
    }
    
    
}

extension personfour: CLLocationManagerDelegate {
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard manager.location != nil else { return }
    }
}

/*
 // MARK: - Navigation
 
 // In a storyboard-based application, you will often want to do a little preparation before navigation
 override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
 // Get the new view controller using segue.destinationViewController.
 // Pass the selected object to the new view controller.
 }
 */



