import 'dart:convert' as convert;

import 'package:chinnaas_customer/base_controller.dart';
import 'package:chinnaas_customer/config/api_client.dart';
import 'package:chinnaas_customer/constants.dart';
import 'package:chinnaas_customer/navigators/home_navigator.dart';
import 'package:chinnaas_customer/utlis/places_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class GetLocationController extends BaseController {
  final Geocoding _geocoding = Geocoding();
  final MapController mapController = MapController();
  HomeNavigator? navigator;

  RxList<Predictions> locationList = <Predictions>[].obs;
  final Map<String, LatLng> _nominatimCoords = {};

  TextEditingController locationController = TextEditingController();
  TextEditingController currentLocationController = TextEditingController();
  String selectedPlaceId = "";
  double? lat, lng;
  double? locateLat, locateLng;

  final Rx<LatLng> mapCenter = const LatLng(13.0827, 80.2707).obs;
  final RxBool isLocating = false.obs;
  final RxBool isSaving = false.obs;

  var isPlaceSelect = [true, false, false].obs;
  List place = ["Home", "Office", "Others"];

  var isDeliveryAddress = true.obs;

  @override
  void onInit() {
    super.onInit();
    final savedLat = double.tryParse(appPreference.preferredLat ?? "");
    final savedLng = double.tryParse(appPreference.preferredLng ?? "");
    if (savedLat != null && savedLng != null) {
      locateLat = savedLat;
      locateLng = savedLng;
      mapCenter.value = LatLng(savedLat, savedLng);
    }
    if ((appPreference.deliveryAddress ?? "").isNotEmpty) {
      currentLocationController.text = appPreference.deliveryAddress!;
    }
  }

  Future<void> searchPlaces(String value) async {
    final query = value.trim();
    if (query.isEmpty) {
      locationList.clear();
      return;
    }

    try {
      final autoCompleteUrl =
          "https://maps.googleapis.com/maps/api/place/autocomplete/json?input=${Uri.encodeComponent(query)}&types=geocode&key=$googleMapKey";
      final response = await http.get(Uri.parse(autoCompleteUrl));
      final json = convert.jsonDecode(response.body);
      if (json["status"] == "OK") {
        final list = PlaceSearch.fromJson(json);
        locationList.assignAll(list.predictions);
        return;
      }
    } catch (_) {}

    // Fallback to OpenStreetMap Nominatim when Google Places key is unavailable
    try {
      final nominatimUrl = Uri.parse(
        "https://nominatim.openstreetmap.org/search?q=${Uri.encodeComponent(query)}&format=json&limit=6&addressdetails=1",
      );
      final response = await http.get(
        nominatimUrl,
        headers: {"User-Agent": "FoodAppCustomer/1.0"},
      );
      if (response.statusCode == 200) {
        final List<dynamic> results = convert.jsonDecode(response.body);
        _nominatimCoords.clear();
        final List<Predictions> mapped = [];
        for (final item in results) {
          final desc = item["display_name"]?.toString() ?? "";
          final placeId = item["place_id"]?.toString() ?? desc;
          final latVal = double.tryParse(item["lat"]?.toString() ?? "");
          final lonVal = double.tryParse(item["lon"]?.toString() ?? "");
          if (desc.isNotEmpty && latVal != null && lonVal != null) {
            _nominatimCoords[placeId] = LatLng(latVal, lonVal);
            mapped.add(
              Predictions(
                description: desc,
                placeId: placeId,
                matchedSubstrings: const [],
                reference: placeId,
                structuredFormatting: StructuredFormatting(
                  mainText: desc,
                  mainTextMatchedSubstrings: const [],
                  secondaryText: "",
                ),
                terms: const [],
                types: const [],
              ),
            );
          }
        }
        locationList.assignAll(mapped);
      }
    } catch (e) {
      debugPrint("Search error: $e");
    }
  }

  Future<void> selectPrediction(Predictions prediction) async {
    locationController.text = prediction.description;
    selectedPlaceId = prediction.placeId;
    locationController.selection = TextSelection.fromPosition(
      TextPosition(offset: locationController.text.length),
    );
    currentLocationController.text = prediction.description;
    locationList.clear();

    if (_nominatimCoords.containsKey(prediction.placeId)) {
      final pos = _nominatimCoords[prediction.placeId]!;
      _updatePin(pos.latitude, pos.longitude);
    } else {
      await getLatLng(prediction.placeId);
      if (lat != null && lng != null) {
        _updatePin(lat!, lng!);
      }
    }
  }

  Future<String> getLatLng(String value) async {
    try {
      final result =
          "https://maps.googleapis.com/maps/api/place/details/json?place_id=$value&key=$googleMapKey";
      final response = await http.get(Uri.parse(result));
      final json = convert.jsonDecode(response.body);
      if (json["result"] != null) {
        lat = (json["result"]["geometry"]["location"]["lat"] as num).toDouble();
        lng = (json["result"]["geometry"]["location"]["lng"] as num).toDouble();
      }
    } catch (e) {
      debugPrint("getLatLng error: $e");
    }
    return "";
  }

  void _updatePin(double newLat, double newLng) {
    locateLat = newLat;
    locateLng = newLng;
    final target = LatLng(newLat, newLng);
    mapCenter.value = target;
    try {
      mapController.move(target, 16.0);
    } catch (_) {}
  }

  Future<void> onMapTapped(LatLng tappedPoint) async {
    _updatePin(tappedPoint.latitude, tappedPoint.longitude);
    await _reverseGeocode(tappedPoint.latitude, tappedPoint.longitude);
  }

  Future<void> _reverseGeocode(double targetLat, double targetLng) async {
    try {
      final List<Placemark> placeMarks =
          await _geocoding.placemarkFromCoordinates(targetLat, targetLng);
      if (placeMarks.isNotEmpty) {
        final p = placeMarks.first;
        final parts = [
          p.subLocality ?? "",
          p.locality ?? "",
          p.administrativeArea ?? "",
          p.postalCode ?? "",
        ].where((e) => e.trim().isNotEmpty).toList();
        if (parts.isNotEmpty) {
          currentLocationController.text = parts.join(", ");
          return;
        }
      }
    } catch (_) {}

    // Nominatim reverse-geocoding fallback
    try {
      final uri = Uri.parse(
        "https://nominatim.openstreetmap.org/reverse?lat=$targetLat&lon=$targetLng&format=json",
      );
      final res = await http.get(
        uri,
        headers: {"User-Agent": "FoodAppCustomer/1.0"},
      );
      if (res.statusCode == 200) {
        final data = convert.jsonDecode(res.body);
        final displayName = data["display_name"]?.toString() ?? "";
        if (displayName.isNotEmpty) {
          currentLocationController.text = displayName;
        }
      }
    } catch (e) {
      debugPrint("Reverse geocode error: $e");
    }
  }

  Future<void> getLocation([BuildContext? context]) async {
    isLocating.value = true;
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (context != null) {
          showSnackBar("Please enable GPS / Location services", context);
        }
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (context != null) {
          showSnackBar(
              "Location permission is required to detect your address", context);
        }
        return;
      }

      final Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      _updatePin(position.latitude, position.longitude);
      await _reverseGeocode(position.latitude, position.longitude);
    } catch (e) {
      debugPrint("getLocation error: $e");
      if (context != null) {
        showSnackBar("Unable to fetch current location", context);
      }
    } finally {
      isLocating.value = false;
    }
  }

  Future<void> _ensureCoordinates() async {
    if (locateLat != null && locateLng != null) return;
    final query = currentLocationController.text.isNotEmpty
        ? currentLocationController.text
        : locationController.text;
    if (query.isEmpty) return;

    try {
      final List<Location> placeMarks =
          await _geocoding.locationFromAddress(query);
      if (placeMarks.isNotEmpty) {
        locateLat = placeMarks.first.latitude;
        locateLng = placeMarks.first.longitude;
        return;
      }
    } catch (_) {}

    try {
      final uri = Uri.parse(
        "https://nominatim.openstreetmap.org/search?q=${Uri.encodeComponent(query)}&format=json&limit=1",
      );
      final res = await http.get(
        uri,
        headers: {"User-Agent": "FoodAppCustomer/1.0"},
      );
      if (res.statusCode == 200) {
        final List<dynamic> list = convert.jsonDecode(res.body);
        if (list.isNotEmpty) {
          locateLat = double.tryParse(list.first["lat"]?.toString() ?? "");
          locateLng = double.tryParse(list.first["lon"]?.toString() ?? "");
        }
      }
    } catch (_) {}
  }

  Future<void> saveLocation(BuildContext context, String? from) async {
    final int ind = isPlaceSelect.indexOf(true);
    if (ind == -1) {
      showSnackBar("Please select a location tag (Home, Office, or Others)",
          context);
      return;
    }
    if (currentLocationController.text.trim().isEmpty) {
      showSnackBar("Please select or enter your delivery address", context);
      return;
    }
    if (from == "auth" && !isDeliveryAddress.value) {
      showSnackBar("Please set this as your delivery address", context);
      return;
    }

    isSaving.value = true;
    try {
      await _ensureCoordinates();
      final finalLat = (locateLat ?? mapCenter.value.latitude).toString();
      final finalLng = (locateLng ?? mapCenter.value.longitude).toString();

      final Map<String, String> params = {
        "location": currentLocationController.text.trim(),
        "location_type": place[ind].toString().toLowerCase(),
        "lat": finalLat,
        "lngt": finalLng,
        "delivery_address": isDeliveryAddress.value ? "1" : "0"
      };

      final value = await http.post(
        ApiServices().updateLocation,
        headers: {"token": appPreference.accessToken ?? ""},
        body: convert.jsonEncode(params),
      );

      final response = convert.jsonDecode(value.body);
      if (response["success"] == "true") {
        if (isDeliveryAddress.value) {
          appPreference.deliveryAddress = currentLocationController.text.trim();
          deliveryAddress.value = currentLocationController.text.trim();
        }
        appPreference.preferredLocation = currentLocationController.text.trim();
        appPreference.preferredLat = finalLat;
        appPreference.preferredLng = finalLng;
        showSnackBar(
            response["message"]?.toString() ?? "Location saved", context);
        navigator?.navigateScreen(Screens.home, "");
      } else {
        showSnackBar(
          response["message"]?.toString() ?? "Failed to save location",
          context,
        );
      }
    } catch (e) {
      debugPrint("saveLocation error: $e");
      showSnackBar("Could not save location. Please try again.", context);
    } finally {
      isSaving.value = false;
    }
  }
}
