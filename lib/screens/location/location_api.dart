import 'dart:convert';

import 'package:letz_go/model/user_model.dart';
import 'package:letz_go/service/api_service.dart';

class LocationApi{
  final ApiService? apiClient;

  LocationApi({required this.apiClient});

  Future<UserModel> location(url , Map<String , dynamic> body)async{
    var response = await apiClient?.post(url, body);
    return UserModel.fromJson(jsonDecode(response!.body));
  }
}