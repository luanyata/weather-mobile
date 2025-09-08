import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:weather/models/weather_model.dart';
import 'package:weather/services/weather_service.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final _weatherService = WeatherService(
    const String.fromEnvironment('API_KEY'),
  );

  Weather? _weather;
  bool _isLoading = true;
  String? _errorMessage;

  String _getErrorMessage(dynamic error) {
    String errorStr = error.toString();

    if (errorStr.contains('Failed to load weather data')) {
      return 'Não foi possível obter os dados do clima. Verifique sua conexão.';
    } else if (errorStr.contains('Location permissions are denied')) {
      return 'Permissão de localização negada. Ative nas configurações.';
    } else if (errorStr.contains('No address available')) {
      return 'Não foi possível determinar sua localização atual.';
    } else {
      return 'Erro inesperado. Tente novamente mais tarde.';
    }
  }

  _fetchWeather() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      String cityName = await _weatherService.getCurrentCity();
      Weather weather = await _weatherService.getWeather(cityName);
      setState(() {
        _weather = weather;
        _isLoading = false;
      });
    } catch (e) {
      // Handle error
      setState(() {
        _isLoading = false;
        _errorMessage = _getErrorMessage(e);
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_getErrorMessage(e)),
            backgroundColor: Colors.red[700],
            duration: const Duration(seconds: 5),
            action: SnackBarAction(
              label: 'Tentar novamente',
              textColor: Colors.white,
              onPressed: _fetchWeather,
            ),
          ),
        );
      }
    }
  }

  String getWeatherAnimation(String? mainCondition) {
    if (mainCondition == null) {
      return 'assets/sunny.json';
    }

    switch (mainCondition.toLowerCase()) {
      // Condições nebulosas e com baixa visibilidade
      case 'mist':
      case 'fog':
      case 'haze':
      case 'smoke':
        return 'assets/mist.json';

      // Condições ventosas e nubladas
      case 'clouds':
      case 'dust':
      case 'sand':
      case 'ash':
      case 'squall':
        return 'assets/windy.json';

      // Chuvas leves a moderadas
      case 'rain':
      case 'drizzle':
      case 'shower rain':
      case 'light rain':
      case 'moderate rain':
        return 'assets/partly-shower.json';

      // Tempestades e chuvas intensas
      case 'thunderstorm':
      case 'storm':
      case 'tornado':
      case 'heavy rain':
        return 'assets/storm.json';

      // Neve e condições frias ventosas
      case 'snow':
      case 'sleet':
      case 'freezing rain':
        return 'assets/windy.json';

      // Condições claras
      case 'clear':
      case 'sunny':
        return 'assets/sunny.json';

      default:
        return 'assets/sunny.json';
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      body: SafeArea(
        child: Center(
          child: _isLoading
              ? const CircularProgressIndicator(color: Colors.white)
              : _errorMessage != null
              ? _buildErrorWidget()
              : _buildWeatherWidget(),
        ),
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.error_outline, size: 64, color: Colors.red[400]),
        const SizedBox(height: 20),
        Text(
          'Ops!',
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w300,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            _errorMessage!,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: Colors.white70),
          ),
        ),
        const SizedBox(height: 30),
        ElevatedButton(
          onPressed: _fetchWeather,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue[600],
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          child: const Text('Tentar novamente'),
        ),
      ],
    );
  }

  Widget _buildWeatherWidget() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // City name
        Text(
          _weather?.cityName ?? 'Loading city...',
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w300,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 20),

        // Weather animation
        SizedBox(
          width: 200,
          height: 200,
          child: Lottie.asset(
            getWeatherAnimation(_weather?.mainCondition),
            fit: BoxFit.contain,
          ),
        ),

        const SizedBox(height: 20),

        // Temperature
        Text(
          '${_weather?.temperature.round() ?? '--'}°C',
          style: const TextStyle(
            fontSize: 72,
            fontWeight: FontWeight.w100,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 10),

        // Weather condition
        Text(
          _weather?.mainCondition ?? 'Loading...',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w300,
            color: Colors.white70,
          ),
        ),

        const SizedBox(height: 40),

        // Refresh button
        IconButton(
          onPressed: _fetchWeather,
          icon: const Icon(Icons.refresh, color: Colors.white70, size: 32),
        ),
      ],
    );
  }
}
