import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../services/location_service.dart';

class HomepageController extends GetxController {
  final LocationService _locationService = LocationService();
  
  // Reactive variables
  var latitude = 0.0.obs;
  var longitude = 0.0.obs;
  var isLoading = false.obs;
  var isOnline = true.obs;
  var locationMessage = 'Tap to get location'.obs;
  var accuracy = 0.0.obs;
  
  @override
  void onInit() {
    super.onInit();
    checkConnectivity();
    listenToConnectivityChanges();
  }
  
  // Check internet connectivity
  void checkConnectivity() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    isOnline.value = connectivityResult != ConnectivityResult.none;
  }
  
  // Listen to connectivity changes
  void listenToConnectivityChanges() {
    Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> results) {
      // Check if any of the connectivity results indicate connection
      isOnline.value = !results.contains(ConnectivityResult.none);
      locationMessage.value = isOnline.value 
          ? 'Online mode - Tap to get location'
          : 'Offline mode - Tap to get location';
    });
  }
  
  // Get user location (works both online and offline)
  Future<void> getUserLocation() async {
    try {
      isLoading.value = true;
      locationMessage.value = 'Getting location...';
      
      Position position = await _locationService.getCurrentLocation();
      
      latitude.value = position.latitude;
      longitude.value = position.longitude;
      accuracy.value = position.accuracy;
      
      locationMessage.value = isOnline.value 
          ? 'Location found (Online)'
          : 'Location found (Offline)';
          
    } catch (e) {
      locationMessage.value = 'Error: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }
  
  // Reset location data
  void resetLocation() {
    latitude.value = 0.0;
    longitude.value = 0.0;
    accuracy.value = 0.0;
    locationMessage.value = isOnline.value 
        ? 'Online mode - Tap to get location'
        : 'Offline mode - Tap to get location';
  }
}