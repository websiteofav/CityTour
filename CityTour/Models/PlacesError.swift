//
//  PlacesError.swift
//  CityTour
//
//  Created by Avinash Upadhyay on 05/06/25.
//

import Foundation

enum PlacesError: Error{
    case invalidUrl, invalidResponse, badRequestError, serverError
}
