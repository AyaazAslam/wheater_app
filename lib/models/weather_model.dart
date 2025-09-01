class WeatherModel {
  final double temperature;
  final double feelsLike;
  final double humidity;
  final double windSpeed;
  final String description;
  final String icon;
  final String cityName;
  final String country;
  final double latitude;
  final double longitude;
  final DateTime dateTime;
  final int pressure;
  final double visibility;
  final double uvIndex;
  final List<HourlyForecast> hourlyForecast;
  final List<DailyForecast> dailyForecast;

  WeatherModel({
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.description,
    required this.icon,
    required this.cityName,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.dateTime,
    required this.pressure,
    required this.visibility,
    required this.uvIndex,
    required this.hourlyForecast,
    required this.dailyForecast,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      temperature: (json['main']?['temp'] ?? 0.0).toDouble(),
      feelsLike: (json['main']?['feels_like'] ?? 0.0).toDouble(),
      humidity: (json['main']?['humidity'] ?? 0.0).toDouble(),
      windSpeed: (json['wind']?['speed'] ?? 0.0).toDouble(),
      description: json['weather']?[0]?['description'] ?? '',
      icon: json['weather']?[0]?['icon'] ?? '',
      cityName: json['name'] ?? '',
      country: json['sys']?['country'] ?? '',
      latitude: (json['coord']?['lat'] ?? 0.0).toDouble(),
      longitude: (json['coord']?['lon'] ?? 0.0).toDouble(),
      dateTime: DateTime.fromMillisecondsSinceEpoch(
        (json['dt'] ?? 0) * 1000,
      ),
      pressure: json['main']?['pressure'] ?? 0,
      visibility: (json['visibility'] ?? 0.0).toDouble(),
      uvIndex: 0.0, // OpenWeatherMap doesn't provide UV index in free tier
      hourlyForecast: [],
      dailyForecast: [],
    );
  }

  factory WeatherModel.empty() {
    return WeatherModel(
      temperature: 0.0,
      feelsLike: 0.0,
      humidity: 0.0,
      windSpeed: 0.0,
      description: '',
      icon: '',
      cityName: '',
      country: '',
      latitude: 0.0,
      longitude: 0.0,
      dateTime: DateTime.now(),
      pressure: 0,
      visibility: 0.0,
      uvIndex: 0.0,
      hourlyForecast: [],
      dailyForecast: [],
    );
  }
}

class HourlyForecast {
  final DateTime time;
  final double temperature;
  final String icon;
  final String description;
  final double humidity;
  final double windSpeed;

  HourlyForecast({
    required this.time,
    required this.temperature,
    required this.icon,
    required this.description,
    required this.humidity,
    required this.windSpeed,
  });

  factory HourlyForecast.fromJson(Map<String, dynamic> json) {
    return HourlyForecast(
      time: DateTime.fromMillisecondsSinceEpoch(
        (json['dt'] ?? 0) * 1000,
      ),
      temperature: (json['temp'] ?? 0.0).toDouble(),
      icon: json['weather']?[0]?['icon'] ?? '',
      description: json['weather']?[0]?['description'] ?? '',
      humidity: (json['humidity'] ?? 0.0).toDouble(),
      windSpeed: (json['wind_speed'] ?? 0.0).toDouble(),
    );
  }
}

class DailyForecast {
  final DateTime date;
  final double maxTemp;
  final double minTemp;
  final String icon;
  final String description;
  final double humidity;
  final double windSpeed;

  DailyForecast({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.icon,
    required this.description,
    required this.humidity,
    required this.windSpeed,
  });

  factory DailyForecast.fromJson(Map<String, dynamic> json) {
    return DailyForecast(
      date: DateTime.fromMillisecondsSinceEpoch(
        (json['dt'] ?? 0) * 1000,
      ),
      maxTemp: (json['temp']?['max'] ?? 0.0).toDouble(),
      minTemp: (json['temp']?['min'] ?? 0.0).toDouble(),
      icon: json['weather']?[0]?['icon'] ?? '',
      description: json['weather']?[0]?['description'] ?? '',
      humidity: (json['humidity'] ?? 0.0).toDouble(),
      windSpeed: (json['wind_speed'] ?? 0.0).toDouble(),
    );
  }
}
