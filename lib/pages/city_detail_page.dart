import 'package:flutter/material.dart';
import '../models/weather_data.dart';

class CityDetailPage extends StatelessWidget {
  final WeatherData weather;

  const CityDetailPage({super.key, required this.weather});

  IconData _getWeatherIcon() {
    switch (weather.iconCode) {
      case 'sunny':
        return Icons.wb_sunny;
      case 'cloudy':
        return Icons.cloud;
      case 'partly_cloudy':
        return Icons.wb_cloudy;
      case 'rainy':
        return Icons.water_drop;
      default:
        return Icons.wb_sunny;
    }
  }

  Color _getWeatherColor() {
    switch (weather.iconCode) {
      case 'sunny':
        return Colors.orange;
      case 'cloudy':
        return Colors.grey;
      case 'partly_cloudy':
        return Colors.blueGrey;
      case 'rainy':
        return Colors.blue;
      default:
        return Colors.orange;
    }
  }

  String _getWeatherDescription() {
    switch (weather.iconCode) {
      case 'sunny':
        return 'Cuaca cerah sepanjang hari. Cocok untuk aktivitas outdoor.';
      case 'cloudy':
        return 'Langit berawan. Suhu cukup sejuk untuk beraktivitas.';
      case 'partly_cloudy':
        return 'Berawan sebagian. Kemungkinan hujan ringan di sore hari.';
      case 'rainy':
        return 'Hujan turun. Pastikan membawa payung saat keluar.';
      default:
        return 'Kondisi cuaca normal.';
    }
  }

  List<Map<String, String>> _getHourlyForecast() {
    final baseTemp = weather.temperature;
    return [
      {'time': '08:00', 'temp': '${(baseTemp - 3).toStringAsFixed(0)}°C'},
      {'time': '10:00', 'temp': '${(baseTemp - 1).toStringAsFixed(0)}°C'},
      {'time': '12:00', 'temp': '${baseTemp.toStringAsFixed(0)}°C'},
      {'time': '14:00', 'temp': '${(baseTemp + 2).toStringAsFixed(0)}°C'},
      {'time': '16:00', 'temp': '${(baseTemp + 1).toStringAsFixed(0)}°C'},
      {'time': '18:00', 'temp': '${(baseTemp - 1).toStringAsFixed(0)}°C'},
    ];
  }

  @override
  Widget build(BuildContext context) {
    final hourlyForecast = _getHourlyForecast();

    return Scaffold(
      appBar: AppBar(
        title: Text(weather.cityName),
        backgroundColor: _getWeatherColor(),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    _getWeatherColor(),
                    _getWeatherColor().withValues(alpha: 0.7),
                  ],
                ),
              ),
              child: Column(
                children: [
                  Icon(_getWeatherIcon(), size: 120, color: Colors.white),
                  const SizedBox(height: 16),
                  Text(
                    '${weather.temperature.toStringAsFixed(0)}°C',
                    style: const TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.w300,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    weather.condition,
                    style: const TextStyle(fontSize: 24, color: Colors.white70),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Deskripsi',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _getWeatherDescription(),
                    style: const TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Prakiraan Per Jam',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 90,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: hourlyForecast.length,
                      itemBuilder: (context, index) {
                        final forecast = hourlyForecast[index];
                        return Container(
                          width: 70,
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: _getWeatherColor().withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                forecast['time']!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Icon(
                                _getWeatherIcon(),
                                size: 20,
                                color: _getWeatherColor(),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                forecast['temp']!,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Informasi Tambahan',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoRow('Kelembaban', '65%', Icons.water_drop),
                  _buildInfoRow('Kecepatan Angin', '12 km/h', Icons.air),
                  _buildInfoRow('Tekanan Udara', '1013 hPa', Icons.compress),
                  _buildInfoRow('Jarak Pandang', '10 km', Icons.visibility),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Kembali ke Beranda'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                        backgroundColor: _getWeatherColor(),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 24, color: _getWeatherColor()),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 16))),
          Text(
            value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
