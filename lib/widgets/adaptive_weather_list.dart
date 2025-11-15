import 'package:flutter/material.dart';
import '../models/weather_data.dart';
import '../widgets/weather_card.dart';

class AdaptiveWeatherList extends StatelessWidget {
  final List<WeatherData> weatherList;

  const AdaptiveWeatherList({super.key, required this.weatherList});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth <= 600) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: weatherList.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: WeatherCard(weather: weatherList[index]),
              );
            },
          );
        } else {
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.2,
            ),
            itemCount: weatherList.length,
            itemBuilder: (context, index) {
              return WeatherCard(weather: weatherList[index]);
            },
          );
        }
      },
    );
  }
}
