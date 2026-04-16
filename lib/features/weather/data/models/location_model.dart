import '../../domain/entities/location_entity.dart';

class LocationModel extends LocationEntity {
  const LocationModel({
    required super.name,
    required super.country,
    required super.latitude,
    required super.longitude,
    super.admin1,
    super.timezone,
    super.isSelected,
  });

  factory LocationModel.fromGeocodingJson(Map<String, dynamic> json) {
    return LocationModel(
      name: json['name'] ?? '',
      country: json['country'] ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      admin1: json['admin1'],
      timezone: json['timezone'],
      isSelected: false,
    );
  }

  factory LocationModel.fromCacheJson(Map<String, dynamic> json) {
    return LocationModel(
      name: json['name'] ?? '',
      country: json['country'] ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      admin1: json['admin1'],
      timezone: json['timezone'],
      isSelected: json['isSelected'] ?? false,
    );
  }

  Map<String, dynamic> toCacheJson() {
    return {
      'name': name,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'admin1': admin1,
      'timezone': timezone,
      'isSelected': isSelected,
    };
  }

  factory LocationModel.fromEntity(LocationEntity entity) {
    return LocationModel(
      name: entity.name,
      country: entity.country,
      latitude: entity.latitude,
      longitude: entity.longitude,
      admin1: entity.admin1,
      timezone: entity.timezone,
      isSelected: entity.isSelected,
    );
  }
}