import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';
import '../services/location_service.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherService _weatherService = WeatherService();
  final LocationService _locationService = LocationService();

  WeatherModel? _currentWeather;
  List<DailyForecast> _dailyForecast = [];
  List<HourlyForecast> _hourlyForecast = [];
  bool _isLoading = false;
  String? _error;
  String _currentCity = '';
  Position? _currentPosition;

  // Getters
  WeatherModel? get currentWeather => _currentWeather;
  List<DailyForecast> get dailyForecast => _dailyForecast;
  List<HourlyForecast> get hourlyForecast => _hourlyForecast;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get currentCity => _currentCity;
  Position? get currentPosition => _currentPosition;

  // Initialize weather data
  Future<void> initializeWeather() async {
    try {
      _setLoading(true);
      _clearError();

      // Try to get current location
      Position? position = await _locationService.getCurrentLocation();
      if (position != null) {
        _currentPosition = position;
        await _getForecastData(position.latitude, position.longitude);
      } else {
        // Fallback to default city
        await getWeatherByCity('London');
      }
    } catch (e) {
      _setError('Failed to initialize weather: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Get weather by city name
  Future<void> getWeatherByCity(String cityName) async {
    try {
      _setLoading(true);
      _clearError();
      _currentCity = cityName;

      final weather = await _weatherService.getWeatherByCity(cityName);
      _currentWeather = weather;
      _currentPosition = Position(
        latitude: weather.latitude,
        longitude: weather.longitude,
        timestamp: DateTime.now(),
        accuracy: 0,
        altitude: 0,
        heading: 0,
        speed: 0,
        speedAccuracy: 0,
        altitudeAccuracy: 0,
        headingAccuracy: 0,
      );

      // Get forecast data
      await _getForecastData(weather.latitude, weather.longitude);

      notifyListeners();
    } catch (e) {
      _setError('Failed to get weather for $cityName: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Get weather by coordinates
  Future<void> getWeatherByCoordinates(double latitude, double longitude) async {
    try {
      _setLoading(true);
      _clearError();

      final weather = await _weatherService.getWeatherByCoordinates(
        latitude,
        longitude,
      );
      _currentWeather = weather;
      _currentCity = weather.cityName;

      // Get forecast data
      await _getForecastData(latitude, longitude);

      notifyListeners();
    } catch (e) {
      _setError('Failed to get weather for coordinates: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Get forecast data
  Future<void> _getForecastData(double latitude, double longitude) async {
    try {
      // Get daily forecast
      _dailyForecast = await _weatherService.getForecastByCoordinates(
        latitude,
        longitude,
      );

      // Get hourly forecast
      _hourlyForecast = await _weatherService.getHourlyForecast(
        latitude,
        longitude,
      );
    } catch (e) {
      print('Failed to get forecast data: $e');
    }
  }

  // Refresh weather data
  Future<void> refreshWeather() async {
    if (_currentPosition != null) {
      await getWeatherByCoordinates(
        _currentPosition!.latitude,
        _currentPosition!.longitude,
      );
    } else if (_currentCity.isNotEmpty) {
      await getWeatherByCity(_currentCity);
    }
  }

  // Search cities
  Future<List<String>> searchCities(String query) async {
    if (query.length < 2) return [];
    return await _weatherService.searchCities(query);
  }

  // Get current location weather
  Future<void> getCurrentLocationWeather() async {
    try {
      _setLoading(true);
      _clearError();

      Position? position = await _locationService.getCurrentLocation();
      if (position != null) {
        _currentPosition = position;
        await getWeatherByCoordinates(position.latitude, position.longitude);
      } else {
        _setError('Location permission denied or location services disabled');
      }
    } catch (e) {
      _setError('Failed to get current location: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Request location permission
  Future<bool> requestLocationPermission() async {
    return await _locationService.requestLocationPermission();
  }

  // Private helper methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }

  // Clear all data
  void clearData() {
    _currentWeather = null;
    _dailyForecast.clear();
    _hourlyForecast.clear();
    _currentCity = '';
    _currentPosition = null;
    _clearError();
    notifyListeners();
  }
}
