# 🌤️ Luxury Weather App

A beautiful and feature-rich weather application built with Flutter, featuring MVVM architecture, dark mode support, maps integration, and stunning animations.

## ✨ Features

- **🌍 Real-time Weather Data**: Get current weather conditions for any city worldwide
- **📍 GPS Location**: Automatic weather updates based on your current location
- **🗺️ Interactive Maps**: View weather locations on beautiful Google Maps
- **🌙 Dark Mode**: Elegant dark/light theme switching
- **⏰ Hourly Forecast**: 24-hour detailed weather predictions
- **📅 5-Day Forecast**: Extended weather outlook
- **🔍 Smart Search**: City search with autocomplete suggestions
- **🎨 Luxury UI**: Beautiful gradients, animations, and modern design
- **📱 Responsive Design**: Optimized for all screen sizes
- **🔄 Pull to Refresh**: Easy data updates
- **🌐 Offline Support**: Cached weather data

## 🏗️ Architecture

This app follows the **MVVM (Model-View-ViewModel)** architecture pattern:

- **Models**: Data classes for weather information
- **Views**: UI screens and widgets
- **ViewModels**: Business logic and state management using Provider
- **Services**: API calls and location services

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.9.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd wheater_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure API Keys**

   **For OpenWeatherMap API:**
   - Sign up at [OpenWeatherMap](https://openweathermap.org/api)
   - Get your API key
   - Replace `YOUR_API_KEY_HERE` in `lib/services/weather_service.dart`

   **For Google Maps (Android):**
   - Get Google Maps API key from [Google Cloud Console](https://console.cloud.google.com/)
   - Add to `android/app/src/main/AndroidManifest.xml`:
   ```xml
   <meta-data
       android:name="com.google.android.geo.API_KEY"
       android:value="YOUR_GOOGLE_MAPS_API_KEY"/>
   ```

   **For Google Maps (iOS):**
   - Add to `ios/Runner/AppDelegate.swift`:
   ```swift
   GMSServices.provideAPIKey("YOUR_GOOGLE_MAPS_API_KEY")
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 📱 App Structure

```
lib/
├── models/           # Data models
├── services/         # API and location services
├── providers/        # State management (ViewModels)
├── views/           # Screen widgets
├── widgets/         # Reusable UI components
└── utils/           # Utility functions
```

## 🎨 UI Components

- **SplashScreen**: Animated welcome screen with weather icons
- **HomeScreen**: Main weather dashboard with current conditions
- **WeatherCard**: Beautiful current weather display
- **ForecastCard**: Hourly and daily forecast widgets
- **SearchBar**: Smart city search with suggestions
- **WeatherMap**: Interactive location map
- **ForecastScreen**: Detailed extended forecast view

## 🔧 Dependencies

- **State Management**: `provider` for MVVM architecture
- **HTTP Requests**: `http` and `dio` for API calls
- **Maps**: `google_maps_flutter` for location display
- **Location**: `geolocator` and `geocoding` for GPS
- **Animations**: `flutter_animate` and `lottie` for smooth transitions
- **UI**: `shimmer` for loading effects
- **Utilities**: `intl` for date formatting, `shared_preferences` for storage

## 🌟 Key Features Explained

### Dark Mode
- Automatic theme switching
- Persistent theme preferences
- Beautiful gradient backgrounds
- Optimized color schemes

### Location Services
- GPS permission handling
- Automatic location detection
- Fallback to manual city search
- Address reverse geocoding

### Weather Data
- Real-time API integration
- Comprehensive weather metrics
- Hourly and daily forecasts
- Error handling and retry mechanisms

### Maps Integration
- Interactive Google Maps
- Location markers
- Zoom and pan controls
- Responsive map sizing

## 🎯 Usage

1. **Launch the app** - Enjoy the beautiful splash screen
2. **Grant location permissions** - For automatic weather updates
3. **Search for cities** - Use the search bar to find any location
4. **View current weather** - See detailed current conditions
5. **Check forecasts** - Browse hourly and daily predictions
6. **Explore the map** - View your weather location
7. **Toggle themes** - Switch between light and dark modes
8. **Refresh data** - Pull down to update weather information

## 🔒 Permissions

The app requires the following permissions:

- **Location**: To get current weather based on GPS
- **Internet**: To fetch weather data from APIs
- **Storage**: To cache weather information

## 🐛 Troubleshooting

### Common Issues

1. **API Key Errors**
   - Ensure OpenWeatherMap API key is correctly set
   - Check API key permissions and quota

2. **Location Not Working**
   - Grant location permissions in app settings
   - Enable GPS on your device
   - Check location service settings

3. **Maps Not Loading**
   - Verify Google Maps API key configuration
   - Check internet connection
   - Ensure proper platform setup

4. **Build Errors**
   - Run `flutter clean` and `flutter pub get`
   - Check Flutter and Dart SDK versions
   - Verify all dependencies are compatible

## 📱 Platform Support

- ✅ Android (API 21+)
- ✅ iOS (12.0+)
- ✅ Web (Chrome, Firefox, Safari)
- ✅ Desktop (Windows, macOS, Linux)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- [OpenWeatherMap](https://openweathermap.org/) for weather data
- [Google Maps](https://developers.google.com/maps) for mapping services
- [Flutter](https://flutter.dev/) for the amazing framework
- [Provider](https://pub.dev/packages/provider) for state management

## 📞 Support

If you encounter any issues or have questions:

1. Check the troubleshooting section
2. Search existing issues
3. Create a new issue with detailed information
4. Include device info, OS version, and error logs

---

**Enjoy your weather experience! 🌤️✨**
