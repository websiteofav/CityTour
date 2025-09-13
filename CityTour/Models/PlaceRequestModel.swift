//
//  PlaceRequestModel.swift
//  CityTour
//
//  Created by Avinash Upadhyay on 01/06/25.
//

import Foundation

struct PlaceRequest: Encodable {
    let includedTypes: [String]
    let maxResultCount: Int
    let locationRestriction: LocationRestriction
    
    struct LocationRestriction: Encodable {
        let circle: Circle
        
        struct Circle: Encodable {
            let center: Center
            let radius: Double
            
            struct Center: Encodable {
                let latitude: Double
                let longitude: Double
            }
        }
    }
}
