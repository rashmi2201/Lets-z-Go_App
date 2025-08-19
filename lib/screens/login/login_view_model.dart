import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:letz_go/core/database/app_preferences.dart';
import 'package:letz_go/screens/choose_categories/choose_category_screen.dart';
import 'package:letz_go/model/user_model.dart';
import 'package:letz_go/screens/login/login_api.dart';
import 'package:letz_go/service/api_paramater.dart';
import 'package:letz_go/service/api_service.dart';
import 'package:letz_go/service/api_url.dart';


class LoginViewModel with ChangeNotifier {
  BuildContext? context;

  LoginApi? api;

  bool loading = false;

  AppPreferences appPreferences = AppPreferences();

  UserData? user;

  void setLoading(bool value) {
    loading = value;
    notifyListeners();
  }

  void init(BuildContext context) {
    this.context = context;
    api = LoginApi(apiClient: ApiService());
  }

  void onLoginTap(String email, String password) async {
    setLoading(true);
    try {
      final body = {
        ApiParameters.email: email,
        ApiParameters.password: password,
      };
      UserModel response = await api!.login(ApiUrl.login, body);
      if (response.user?.email != null) {
        await appPreferences
            .setUserDetails(jsonEncode(response.user?.toJson()));
        await appPreferences.getUserDetails();
        if (response.token != null) {
          await appPreferences.setAccessToken(response.token!);
        }
        user = await appPreferences.getUserDetails();
        String? accessToken = await appPreferences.getAccessToken();
        print("Access Token: $accessToken");
        Navigator.pushAndRemoveUntil(
            context!,
            MaterialPageRoute(builder: (context) => ChooseCategoriesScreen()),
                (Route route) => false);
        Fluttertoast.showToast(msg: "Login Successful");
      } else {
        print("not done");
        Fluttertoast.showToast(msg: response.message ?? "Login Failed");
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
