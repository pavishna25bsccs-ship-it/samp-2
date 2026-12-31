abstract final class AppConstants {
  static const appName = 'PackSmart';

  static const categories = <String>[
    'Clothing',
    'Toiletries',
    'Documents',
    'Electronics',
    'Medicines',
    'First Aid',
    'Travel Essentials',
  ];

  static const tripTypes = <String>[
    'Weekend',
    'Trekking',
    'Business',
    'Custom',
  ];

  static const weatherOptions = <WeatherOption>[
    WeatherOption(
      label: 'Hot',
      description: 'Light clothes, sunscreen & hydration',
    ),
    WeatherOption(
      label: 'Cold',
      description: 'Warm layers, jacket & insulated gear',
    ),
    WeatherOption(
      label: 'Rainy',
      description: 'Waterproof shell, umbrella & dry bags',
    ),
    WeatherOption(
      label: 'Mild',
      description: 'Comfortable layers for pleasant days',
    ),
  ];

  static const storageTripsKey = 'packsmart_trips_v1';
  static const storageTemplatesKey = 'packsmart_templates_v1';
  static const storageSettingsKey = 'packsmart_settings_v1';
}

class WeatherOption {
  const WeatherOption({
    required this.label,
    required this.description,
  });

  final String label;
  final String description;
}
