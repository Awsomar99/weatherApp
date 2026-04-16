class LocationEntity {
  final String name;
  final String country;
  final double latitude;
  final double longitude;
  final String? admin1;
  final String? timezone;
  final bool isSelected;

  const LocationEntity({
    required this.name,
    required this.country,
    required this.latitude,
    required this.longitude,
    this.admin1,
    this.timezone,
    this.isSelected = false,
  });

  LocationEntity copyWith({
    String? name,
    String? country,
    double? latitude,
    double? longitude,
    String? admin1,
    String? timezone,
    bool? isSelected,
  }) {
    return LocationEntity(
      name: name ?? this.name,
      country: country ?? this.country,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      admin1: admin1 ?? this.admin1,
      timezone: timezone ?? this.timezone,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}