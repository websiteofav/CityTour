//
//  PlacesViewModel.swift
//  CityTour
//
//  Created by Avinash Upadhyay on 01/06/25.
//

import CoreLocation
import Foundation

@MainActor
class PlacesViewModel: NSObject, ObservableObject {

    private let apiClient = APIClient()
    private let locationManager = CLLocationManager()
    private var currentLocation: CLLocation?
    @Published var selectedKeyword: Keyword = .cafe
    @Published var places: [Place] = []
    @Published var isLoading = false
    @Published var showAlert = false
    @Published var alertTitle = ""
    @Published var alertMessage = ""

    override init() {
        super.init()
        locationManager.delegate = self

        locationManager.requestWhenInUseAuthorization()

    }

    func changeKeyword(to keyword: Keyword) async {
        guard let currentLocation = currentLocation else {
            return
        }
        if selectedKeyword == keyword {
            return
        } else {
            selectedKeyword = keyword
        }
        isLoading = true
        let result = await apiClient.searchNearbyPlaces(
            includedTypes: [keyword.apiName], radius: 2000,
            location: currentLocation)
        isLoading = false

        parsedAPI(result: result)
    }

    func fetchPlaces(location: CLLocation) async {
        isLoading = true

        let result = await apiClient.searchNearbyPlaces(
            includedTypes: [selectedKeyword.apiName], radius: 2000,
            location: location)
        isLoading = false

        parsedAPI(result: result)

    }

    private func parsedAPI(result: APIClient.PlacesResults) {

        switch result {
        case .success(let placesResponseModel):
            let placesResponse = placesResponseModel.places
            places = placesResponse ?? []
            break
        case .failure(let placesError):
            switch placesError {
            case .invalidUrl, .invalidResponse, .badRequestError:
                alertTitle = "Something went wrong"
                alertMessage =
                    "We are looking into the issue. Please try agin later."
            case .serverError:
                alertTitle = "Something went wrong"
                alertMessage =
                    "Please check your Internet connect and try again"
            }
            showAlert = true

            break
        }
    }
}

extension PlacesViewModel: CLLocationManagerDelegate {

    nonisolated func locationManager(
        _ manager: CLLocationManager, didFailWithError error: any Error
    ) {

    }

    nonisolated func locationManagerDidChangeAuthorization(
        _ manager: CLLocationManager
    ) {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            manager.requestLocation()
        case .denied, .restricted:
            Task { @MainActor in
                alertTitle = "No Location Access"
                alertMessage =
                    "Please grant location access in settings to allow City Tours to find places around you"
                showAlert = true
            }
        case .notDetermined:
            manager.requestWhenInUseAuthorization()

        default:
            break
        }

    }

    nonisolated func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]  // nonisolated because called from Main Actor and delegate methods are non isolated(actor-isolated)
    ) {

        guard let location = locations.first else {
            return
        }

        Task { @MainActor in
            currentLocation = location

            await fetchPlaces(location: location)
        }

    }
}
