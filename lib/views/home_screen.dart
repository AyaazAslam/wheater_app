import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/weather_card.dart';
import '../widgets/forecast_card.dart';
import '../widgets/search_bar.dart';
import '../widgets/weather_map.dart';
import 'forecast_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize weather data when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WeatherProvider>().initializeWeather();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer2<WeatherProvider, ThemeProvider>(
        builder: (context, weatherProvider, themeProvider, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: themeProvider.isDarkMode
                    ? [
                        Colors.blue.shade900,
                        Colors.blue.shade800,
                        Colors.blue.shade700,
                      ]
                    : [
                        Colors.blue.shade400,
                        Colors.blue.shade300,
                        Colors.blue.shade200,
                      ],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // App Bar
                  _buildAppBar(themeProvider),
                  
                  // Search Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SearchBarWidget(
                      onCitySelected: (city) {
                        weatherProvider.getWeatherByCity(city);
                      },
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Main Content
                  Expanded(
                    child: weatherProvider.isLoading
                        ? _buildLoadingState()
                        : weatherProvider.error != null
                            ? _buildErrorState(weatherProvider.error!)
                            : _buildWeatherContent(weatherProvider),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<WeatherProvider>().getCurrentLocationWeather();
        },
        backgroundColor: Colors.white.withOpacity(0.2),
        child: const Icon(Icons.my_location, color: Colors.white),
      ),
    );
  }

  Widget _buildAppBar(ThemeProvider themeProvider) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Weather',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Your daily weather companion',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                onPressed: () {
                  themeProvider.toggleTheme();
                },
                icon: Icon(
                  themeProvider.isDarkMode
                      ? Icons.wb_sunny
                      : Icons.nightlight_round,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ForecastScreen(),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.calendar_today,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
          SizedBox(height: 20),
          Text(
            'Loading weather data...',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: Colors.white,
              size: 64,
            ),
            const SizedBox(height: 20),
            Text(
              'Error',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              error,
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.read<WeatherProvider>().refreshWeather();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherContent(WeatherProvider weatherProvider) {
    final weather = weatherProvider.currentWeather;
    if (weather == null) return const SizedBox.shrink();

    return RefreshIndicator(
      onRefresh: () => weatherProvider.refreshWeather(),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            // Current Weather Card
            WeatherCard(weather: weather),
            
            const SizedBox(height: 20),
            
            // Hourly Forecast
            if (weatherProvider.hourlyForecast.isNotEmpty)
              ForecastCard(
                title: 'Hourly Forecast',
                forecasts: weatherProvider.hourlyForecast,
                isHourly: true,
              ),
            
            const SizedBox(height: 20),
            
            // Daily Forecast
            if (weatherProvider.dailyForecast.isNotEmpty)
              ForecastCard(
                title: '5-Day Forecast',
                forecasts: weatherProvider.dailyForecast,
                isHourly: false,
              ),
            
            const SizedBox(height: 20),
            
            // Weather Map
            WeatherMapWidget(
              latitude: weather.latitude,
              longitude: weather.longitude,
            ),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
