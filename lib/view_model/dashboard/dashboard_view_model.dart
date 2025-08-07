
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sylo/src/models.dart';
import 'package:sylo/src/repository.dart';
import 'package:sylo/src/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

final dashboardViewModel =
    ChangeNotifierProvider((ref) => DashboardViewModel());

class DashboardViewModel extends ChangeNotifier {
  int _currentIndex = 0;
  int? _exchangeCurrentIndex = 0;

  int get exchangeCurrentIndex => _exchangeCurrentIndex!;
  bool isObscure = false;
  int get currentIndex => _currentIndex;
  String? country, state, locality,subLocality, latitude,longitude, formattedLocation, name, street;

  setPageIndex({int? selectedPageIndex}) {
    _currentIndex = selectedPageIndex ?? 0;
    notifyListeners();
    // getDeviceLocation();
  }
  setExchangePageIndex({int? selectedPageIndex}) {
    _exchangeCurrentIndex = selectedPageIndex ?? 0;
    notifyListeners();
    // getDeviceLocation();
  }

  loadDashboardAmountPreference() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
      isObscure = prefs.getBool('isObscure') ?? false;
      notifyListeners();
  }
  late SharedPreferences sharedPreferences;

  toggleObscure() async {

      isObscure = !isObscure;
      notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isObscure', isObscure);
     notifyListeners();

  }

  Future<void> getDeviceLocation() async {
    final service = LocationService();
    // print(service);
    try {
      final locationData = await service.getLocation();
      if (locationData != null) {
        final placeMark =
        await service.getPlaceMark(locationData: locationData);

        country = placeMark?.country ?? '';
        state = placeMark?.administrativeArea ?? '';
        locality = placeMark?.locality ?? '';
        subLocality = placeMark?.subAdministrativeArea ?? '';
        subLocality = placeMark?.subAdministrativeArea ?? '';
        latitude = locationData.latitude.toString();
        longitude = locationData.longitude.toString();
        name = placeMark?.name ?? ''; // Name of the place (e.g., building or street)
        street = placeMark?.street ?? ''; // Street or landmark
        // addressPlace = placeMark?.country.toString();   addressPlacemarks.reversed.last.locality.toString();
        DummyData.city = "$locality";
        DummyData.state = "$state";
        DummyData.longitude = "$longitude";
        DummyData.latitude = "$latitude";
        formattedLocation =
            "$name, $street, $subLocality, $locality, $state,  (Lat: $latitude, Long: $longitude)"; // Concatenate the fields


        logger.w(' longitude: $longitude ,  latitude $latitude');
        // DummyData.userLatitude = locationData.latitude!;
        // DummyData.userLongitude = locationData.longitude!;

        //logger.t('${DummyData.city} ${DummyData.state}',);
        // logger.t(DummyData.userLatitude);
        // logger.t(DummyData.userLongitude);

        //print('${locationData.latitude!}  + ' ' + ${locationData.longitude!}');
        notifyListeners();
        // fetchVendorsNearYou();
      }
    } on Exception catch (e) {
      logger.e(e);
    }
  }


}
