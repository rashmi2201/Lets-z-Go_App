import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:letz_go/core/database/app_preferences.dart';
import 'package:letz_go/model/user_model.dart';
import 'package:letz_go/screens/login/login_screen.dart';
import 'package:letz_go/screens/signup/signup_api.dart';
import 'package:letz_go/service/api_paramater.dart';
import 'package:letz_go/service/api_service.dart';
import 'package:letz_go/service/api_url.dart';


class SignupViewModel with ChangeNotifier{
  BuildContext? context;

  SignUpApi? api;

  bool loading = false;

  AppPreferences appPreferences = AppPreferences();

  UserData? userData;

  void init(BuildContext context)async{
    this.context = context;
    api = SignUpApi(apiClient: ApiService());
    userData = await appPreferences.getUserDetails();
  }

  void setLoading(bool value){
    loading = value;
    notifyListeners();
  }

  void onSignUpTap(
      String? name,
      String? email,
      String? mobileNumber,
      String? password,
      String? confirmPassword,
      )async{
    setLoading(true);
    try{
      final body = {
        ApiParameters.name: name ?? "",
        ApiParameters.email: email ?? "",
        ApiParameters.mobileNumber: mobileNumber ?? "",
        ApiParameters.password: password ?? "",
        ApiParameters.confirmPassword: confirmPassword ?? "",
      };

      UserModel? response = await api?.signUp(ApiUrl.signUp, body);
      if(response?.success == true){
        await appPreferences.setUserDetails(jsonEncode(response?.user?.toJson()));
        print("user data created successfully");
        Navigator.pushReplacement(context!, MaterialPageRoute(builder: (context) => LoginScreen()));
        Fluttertoast.showToast(msg: response?.message ?? "User created successfully");
      }else{
        print("error");
        if (response?.success == false && response?.errors != null && response!.errors!.isNotEmpty) {
          String firstKey = response.errors!.keys.first;
          List errorList = response.errors![firstKey];
          Fluttertoast.showToast(msg: errorList.first);
        }
      }
    }
    catch(e){
      print(e);
      print("user data not created");
      print("error : ${e.toString()}");
    }
    finally{
      setLoading(false);
    }
  }
}