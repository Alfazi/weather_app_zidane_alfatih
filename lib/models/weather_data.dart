class WeatherData {
  final String cityName;
  final double temperature;
  final String condition;
  final String iconCode;

  WeatherData({
    required this.cityName,
    required this.temperature,
    required this.condition,
    required this.iconCode,
  });

  static List<WeatherData> getDummyData() {
    return [
      WeatherData(
        cityName: 'Jakarta',
        temperature: 32.0,
        condition: 'Cerah',
        iconCode: 'sunny',
      ),
      WeatherData(
        cityName: 'Bandung',
        temperature: 24.0,
        condition: 'Berawan',
        iconCode: 'cloudy',
      ),
      WeatherData(
        cityName: 'Surabaya',
        temperature: 33.0,
        condition: 'Cerah',
        iconCode: 'sunny',
      ),
      WeatherData(
        cityName: 'Yogyakarta',
        temperature: 28.0,
        condition: 'Berawan Sebagian',
        iconCode: 'partly_cloudy',
      ),
      WeatherData(
        cityName: 'Semarang',
        temperature: 30.0,
        condition: 'Hujan Ringan',
        iconCode: 'rainy',
      ),
      WeatherData(
        cityName: 'Malang',
        temperature: 22.0,
        condition: 'Berawan',
        iconCode: 'cloudy',
      ),
      WeatherData(
        cityName: 'Denpasar',
        temperature: 31.0,
        condition: 'Cerah',
        iconCode: 'sunny',
      ),
      WeatherData(
        cityName: 'Medan',
        temperature: 29.0,
        condition: 'Hujan',
        iconCode: 'rainy',
      ),
    ];
  }
}
