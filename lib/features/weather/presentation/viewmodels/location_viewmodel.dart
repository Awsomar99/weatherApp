import 'package:flutter/material.dart';

import '../../domain/entities/location_entity.dart';
import '../../domain/usecases/get_saved_location_usecase.dart';
import '../../domain/usecases/save_location_usecase.dart';
import '../../domain/usecases/search_locations_usecase.dart';

class LocationViewModel extends ChangeNotifier {
  final SearchLocationsUseCase searchLocationsUseCase;
  final SaveLocationUseCase saveLocationUseCase;
  final GetSavedLocationUseCase getSavedLocationUseCase;

  LocationViewModel({
    required this.searchLocationsUseCase,
    required this.saveLocationUseCase,
    required this.getSavedLocationUseCase,
  });

  final TextEditingController searchController = TextEditingController();

  List<LocationEntity> _searchResults = [];
  LocationEntity? _selectedLocation;
  bool _isSearching = false;
  String? _errorMessage;

  List<LocationEntity> get searchResults => _searchResults;
  LocationEntity? get selectedLocation => _selectedLocation;
  bool get isSearching => _isSearching;
  String? get errorMessage => _errorMessage;

  bool get hasSearchText => searchController.text.trim().isNotEmpty;

  Future<void> loadSavedLocation() async {
    try {
      final saved = await getSavedLocationUseCase();
      _selectedLocation = saved;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> searchLocations(String query) async {
    if (query.trim().isEmpty) {
      _searchResults = [];
      _errorMessage = null;
      notifyListeners();
      return;
    }

    _isSearching = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await searchLocationsUseCase(query.trim());
      _searchResults = results;
    } catch (e) {
      _searchResults = [];
      _errorMessage = e.toString();
    } finally {
      _isSearching = false;
      notifyListeners();
    }
  }

  Future<void> selectLocation(LocationEntity location) async {
    final updatedLocation = location.copyWith(isSelected: true);

    await saveLocationUseCase(updatedLocation);
    _selectedLocation = updatedLocation;
    _searchResults = [];
    searchController.text = updatedLocation.name;
    _errorMessage = null;
    notifyListeners();
  }

  void clearSearch() {
    searchController.clear();
    _searchResults = [];
    _errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}