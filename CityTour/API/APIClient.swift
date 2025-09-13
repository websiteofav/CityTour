//
//  APIClient.swift
//  CityTour
//
//  Created by Avinash Upadhyay on 01/06/25.
//

import CoreLocation
import Foundation

class APIClient {
    private let baseUrl = "https://places.googleapis.com/v1/places:searchNearby"
    private let googlePlacesKey = "AIzaSyDU687y5VVDiLLMhu3AraFO9AcvNbljlyM"
    
    typealias PlacesResults = Result<PlacesResponseModel, PlacesError>
    private func responseType(statusCode: Int) -> ResponseType {
        print(statusCode)
        switch statusCode {
        case 100...199:
            return .informational
        case 200...299:
            return .success
        case 300...399:
            return .redirection
        case 400...499:
            return .clientError
        case 500...599:
            return .serverError
        default:
            return .undefined

        }
    }

    func searchNearbyPlaces(
        includedTypes: [String], radius: Double, location: CLLocation
    ) async -> PlacesResults {
        guard let url = URL(string: baseUrl) else {
            print("Invalid URL")
            return .failure(.invalidUrl)
        }

        do {
            let requestBody = PlaceRequest(
                includedTypes: includedTypes,
                maxResultCount: 8,
                locationRestriction: .init(
                    circle: .init(
                        center: .init(
                            latitude:
                                Double(location.coordinate.latitude),
                            longitude:
                                Double(location.coordinate.longitude)
                        ),
                        radius: radius
                    )
                )
            )

            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.setValue(
                "application/json", forHTTPHeaderField: "Content-Type")
            request.setValue(
                googlePlacesKey, forHTTPHeaderField: "X-Goog-Api-Key")
            request.setValue(
                "places.displayName,places.rating,places.name,places.photos,places.formattedAddress",
                forHTTPHeaderField: "X-Goog-FieldMask")
            request.httpBody = try JSONEncoder().encode(requestBody)

            let (data, response) = try await URLSession.shared.data(
                for: request)
            guard let response = response as? HTTPURLResponse else {
                return .failure(.invalidResponse)
            }
            

            let responseType = responseType(statusCode: response.statusCode)

            switch responseType {
            case .serverError, .informational, .redirection, .undefined:
                print("DEBUG: Server Error")
                return .failure(.serverError)
            case  .clientError:
                print("DEBUG: Bad Request")
                return .failure(.badRequestError)
            case .success:
                let decodedJson = try JSONDecoder().decode(
                    PlacesResponseModel.self, from: data)
                return .success(decodedJson)
            }

        } catch {
            print(error.localizedDescription)
            return .failure(.badRequestError)
        }

    }
}
