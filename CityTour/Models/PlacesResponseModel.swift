//
//  PlacesResponseModel.swift
//  CityTour
//
//  Created by Avinash Upadhyay on 01/06/25.
//

import Foundation

struct PlacesResponseModel: Decodable {
    let places: [Place]?
}

struct Place: Decodable, Identifiable {
    var id: String {
        return name ?? ""
    }
    let displayName: LocalizedText?
    let formattedAddress: String?
    let name: String?
    let photos: [Photo]?
    let rating: Double?
}

struct LocalizedText: Decodable {
    let languageCode: String?
    let text: String?
}

struct Photo: Decodable {
    let authorAttributions: [AuthorAttribution]?
    let flagContentUri: String?
    let googleMapsUri: String?
    let heightPx: Int?
    let name: String?
    let widthPx: Int?
}

struct AuthorAttribution: Decodable {
    let displayName: String?
    let photoUri: String?
    let uri: String?
}
