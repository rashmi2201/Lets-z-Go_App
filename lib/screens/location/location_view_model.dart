import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:letz_go/core/database/app_preferences.dart';
import 'package:letz_go/screens/bottom_bar.dart';
import 'package:letz_go/model/user_model.dart';
import 'package:letz_go/screens/location/location_api.dart';
import 'package:letz_go/service/api_paramater.dart';
import 'package:letz_go/service/api_service.dart';
import 'package:letz_go/service/api_url.dart';


class LocationViewModel with ChangeNotifier {
  BuildContext? context;

  LocationApi? api;

  bool loading = false;

  AppPreferences appPreferences = AppPreferences();

  UserData? user;

  void setLoading(bool value) {
    loading = value;
    notifyListeners();
  }

  void init(BuildContext context) {
    this.context = context;
    api = LocationApi(apiClient: ApiService());
  }

  void onLocationSelect(String lat, String long, String location) async {
    setLoading(true);
    try {
      final body = {
        ApiParameters.lat: lat,
        ApiParameters.long: long,
        ApiParameters.location: location,
      };
      UserModel response = await api!.location(ApiUrl.location, body);
      if (response.success == true) {
        await appPreferences
            .setUserDetails(jsonEncode(response.user?.toJson()));
        await appPreferences.getUserDetails();
        user = await appPreferences.getUserDetails();
        Navigator.pushAndRemoveUntil(
            context!,
            MaterialPageRoute(builder: (context) => BottomBarScreen()),
                (Route route) => false);
      } else {
        print("not done");
        Fluttertoast.showToast(msg: response.message ?? "");
      }
    }
    on SocketException {
      Fluttertoast.showToast(msg: "No Internet connection. Please check your Wi-Fi or mobile data.");
    } on TimeoutException {
      Fluttertoast.showToast(msg: "Connection timed out. Try again later.");
    } on FormatException {
      Fluttertoast.showToast(msg: "Bad response format from server.");
    }
    catch (e) {
      print(e);
      Fluttertoast.showToast(msg: "error: ${e.toString()}");
    } finally {
      setLoading(false);
    }
  }
}
