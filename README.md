# CityTour iOS App

A modern iOS application built with SwiftUI that helps users discover nearby places using Google Places API. The app provides an intuitive interface to explore various categories of places around your current location.

## 🌟 Features

- **📍 Location-Based Discovery**: Find places near your current location using Core Location
- **🏪 30+ Place Categories**: Explore coffee shops, restaurants, gyms, hospitals, banks, and much more
- **🎨 Modern SwiftUI Interface**: Clean, responsive design with smooth animations
- **📱 Horizontal Category Selector**: Easy-to-use category browsing with visual feedback
- **🖼️ Async Image Loading**: Place photos loaded asynchronously with loading states
- **⭐ Ratings & Reviews**: View place ratings and detailed information
- **🔄 Real-time Updates**: Switch between categories seamlessly
- **⚠️ Error Handling**: Comprehensive error handling with user-friendly messages
- **🔐 Permission Management**: Proper location permission handling

## 🏗️ Architecture

- **MVVM Pattern**: Clean separation of concerns with `PlacesViewModel`
- **SwiftUI**: Modern declarative UI framework
- **Core Location**: Location services integration
- **Google Places API**: Backend service for place data
- **Async/Await**: Modern concurrency for API calls

## 📱 Screenshots

The app features:
- Horizontal scrollable category selector at the top
- List of nearby places with photos, names, addresses, and ratings
- Loading states and error handling
- Smooth animations and transitions

## 🚀 Getting Started

### Prerequisites

- iOS 17.4+
- Xcode 15.0+
- Google Places API key
- Location permissions

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/websiteofav/CityTour.git
   cd CityTour
   ```

2. **Open in Xcode**
   ```bash
   open CityTour.xcodeproj
   ```

3. **Configure Google Places API**
   - Get your API key from [Google Cloud Console](https://console.cloud.google.com/)
   - Enable Places API
   - Replace the API key in `APIClient.swift`:
   ```swift
   private let googlePlacesKey = "YOUR_API_KEY_HERE"
   ```

4. **Build and Run**
   - Select your target device or simulator
   - Press `Cmd + R` to build and run

### Required Permissions

The app requires location permissions to function:
- **When In Use**: To find nearby places
- **Location Services**: Must be enabled in device settings

## 🏪 Available Categories

The app supports 30+ place categories including:

- **Food & Dining**: Coffee Shops, Restaurants, Pizza, Sushi, Burgers
- **Health & Wellness**: Gyms, Hospitals, Pharmacies, Dentists, Doctors
- **Shopping**: Shopping Malls, Department Stores, Electronics Stores, Supermarkets
- **Services**: Banks, Beauty Salons, Car Repair, Car Wash, Gas Stations
- **Entertainment**: Museums, Tourist Attractions, Stadiums
- **And many more...**

## 🔧 Configuration

### Google Places API Setup

1. Visit [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing one
3. Enable Places API
4. Create credentials (API Key)
5. Restrict the API key to your app bundle ID
6. Replace the key in `APIClient.swift`

### API Configuration

The app uses the following Google Places API endpoints:
- **Search Nearby**: `https://places.googleapis.com/v1/places:searchNearby`
- **Required Fields**: `places.displayName,places.rating,places.name,places.photos,places.formattedAddress`

## 📁 Project Structure

```
CityTour/
├── API/
│   └── APIClient.swift          # Google Places API integration
├── Models/
│   ├── Keyword.swift            # Place categories enum
│   ├── PlaceModel.swift         # Place data model
│   ├── PlaceRequestModel.swift  # API request models
│   ├── PlacesError.swift        # Error handling
│   ├── PlacesResponseModel.swift # API response models
│   └── ResponseType.swift       # HTTP response types
├── ViewModels/
│   └── PlacesViewModel.swift    # MVVM view model
├── Views/
│   └── PlacesView.swift         # Main SwiftUI view
├── Assets.xcassets/             # App icons and assets
└── CityTourApp.swift           # App entry point
```

## 🛠️ Dependencies

- **SwiftUI**: Native iOS UI framework
- **Core Location**: Location services
- **Foundation**: Basic Swift functionality
- **Google Places API**: External service for place data

## 🔒 Security

- API key is stored in the source code (consider using environment variables for production)
- Location data is only used locally and sent to Google Places API
- No user data is stored or transmitted beyond location for place discovery

## 🐛 Troubleshooting

### Common Issues

1. **No places showing**
   - Check if location permissions are granted
   - Verify Google Places API key is correct
   - Ensure Places API is enabled in Google Cloud Console

2. **Location permission denied**
   - Go to Settings > Privacy & Security > Location Services
   - Enable location services for CityTour app

3. **API errors**
   - Check API key validity
   - Verify API quotas and billing
   - Check network connectivity

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Avinash Upadhyay**
- GitHub: [@websiteofav](https://github.com/websiteofav)
- Email: avinashupadhyay56@gmail.com

## 🙏 Acknowledgments

- Google Places API for location data
- Apple for SwiftUI and Core Location frameworks
- iOS development community for inspiration and resources

## 📱 Requirements

- iOS 17.4+
- Xcode 15.0+
- Swift 5.0+
- Location Services enabled

---

**Made with ❤️ using SwiftUI**
