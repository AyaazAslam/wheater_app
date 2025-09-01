import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String _apiKey = 'YOUR_API_KEY_HERE'; // Replace with your API key
  
  // Get current weather by city name
  Future<WeatherModel> getWeatherByCity(String cityName) async {
    try {
      final response = await http.get(
        Uri.parse(
          '$_baseUrl/weather?q=$cityName&appid=$_apiKey&units=metric',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return WeatherModel.fromJson(data);
      } else {
        throw Exception('Failed to load weather data');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get current weather by coordinates
  Future<WeatherModel> getWeatherByCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      final response = await http.get(
        Uri.parse(
          '$_baseUrl/weather?lat=$latitude&lon=$longitude&appid=$_apiKey&units=metric',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return WeatherModel.fromJson(data);
      } else {
        throw Exception('Failed to load weather data');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get 5-day forecast by coordinates
  Future<List<DailyForecast>> getForecastByCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      final response = await http.get(
        Uri.parse(
          '$_baseUrl/forecast?lat=$latitude&lon=$longitude&appid=$_apiKey&units=metric',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> list = data['list'];
        
        // Group by day and get daily forecast
        Map<String, List<dynamic>> dailyData = {};
        for (var item in list) {
          final date = DateTime.fromMillisecondsSinceEpoch(
            (item['dt'] ?? 0) * 1000,
          );
          final dateKey = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
          
          if (!dailyData.containsKey(dateKey)) {
            dailyData[dateKey] = [];
          }
          dailyData[dateKey]!.add(item);
        }

        List<DailyForecast> dailyForecasts = [];
        dailyData.forEach((dateKey, items) {
          if (items.isNotEmpty) {
            final item = items.first;
            dailyForecasts.add(DailyForecast.fromJson(item));
          }
        });

        return dailyForecasts.take(5).toList();
      } else {
        throw Exception('Failed to load forecast data');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get hourly forecast by coordinates
  Future<List<HourlyForecast>> getHourlyForecast(
    double latitude,
    double longitude,
  ) async {
    try {
      final response = await http.get(
        Uri.parse(
          '$_baseUrl/forecast?lat=$latitude&lon=$longitude&appid=$_apiKey&units=metric',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> list = data['list'];
        
        return list.take(24).map((item) => HourlyForecast.fromJson(item)).toList();
      } else {
        throw Exception('Failed to load hourly forecast data');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Search cities by name (for autocomplete)
  Future<List<String>> searchCities(String query) async {
    // This is a simple implementation
    // In a real app, you might want to use a geocoding service
    final cities = [
      'London', 'New York', 'Tokyo', 'Paris', 'Berlin', 'Moscow',
      'Madrid', 'Rome', 'Amsterdam', 'Vienna', 'Prague', 'Budapest',
      'Warsaw', 'Stockholm', 'Oslo', 'Copenhagen', 'Helsinki',
      'Mumbai', 'Delhi', 'Shanghai', 'Beijing', 'Seoul', 'Bangkok',
      'Singapore', 'Jakarta', 'Manila', 'Ho Chi Minh City', 'Hanoi',
      'Sydney', 'Melbourne', 'Brisbane', 'Perth', 'Adelaide',
      'Auckland', 'Wellington', 'Cape Town', 'Johannesburg', 'Nairobi',
      'Lagos', 'Cairo', 'Casablanca', 'Algiers', 'Tunis', 'Rabat',
      'Buenos Aires', 'Sao Paulo', 'Rio de Janeiro', 'Lima', 'Bogota',
      'Mexico City', 'Guatemala City', 'Havana', 'Kingston', 'Port-au-Prince',
      'Toronto', 'Montreal', 'Vancouver', 'Calgary', 'Edmonton',
      'Chicago', 'Los Angeles', 'Houston', 'Phoenix', 'Philadelphia',
      'San Antonio', 'San Diego', 'Dallas', 'San Jose', 'Austin',
    ];

    return cities
        .where((city) => city.toLowerCase().contains(query.toLowerCase()))
        .take(10)
        .toList();
  }
}
