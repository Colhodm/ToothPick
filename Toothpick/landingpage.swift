//
//  landingpage.swift
//  Toothpick
//
//  Created by ananya mukerjee on 9/13/18.
//  Copyright © 2018 Cheney. All rights reserved.
//

import UIKit
import GoogleMobileAds
import GooglePlaces
class landingpage: UIViewController {
    var bannerView: BannerView!
    var distance: Int!
    var numPeople: Int!
    var myPlacesSoFar = [GooglePlaces.GMSPlace]()


    override func viewDidLoad() {
        super.viewDidLoad()
        bannerView = BannerView(adSize: AdSizeBanner)
        addBannerViewToView(bannerView)
        bannerView.adUnitID = "ca-app-pub-3940256099942544/2934735716"
        bannerView.rootViewController = self
        print("ON THE ADVERTISEMENT PAGE")
        bannerView.load(Request())

        // Do any additional setup after loading the view, typically from a nib.
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?)
    {
        if let vc = segue.destination as? endpage
        {
            vc.distance = distance
            vc.numPeople = numPeople
            vc.myPlacesSoFar = myPlacesSoFar
            
        }
    }
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    func addBannerViewToView(_ bannerView: BannerView) {
        bannerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bannerView)
        NSLayoutConstraint.activate([
            bannerView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            bannerView.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
    
    
}
