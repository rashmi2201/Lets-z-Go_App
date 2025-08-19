import 'dart:convert';

import 'package:letz_go/model/user_model.dart';
import 'package:letz_go/service/api_service.dart';


class SignUpApi{
  final ApiService apiClient;

  SignUpApi({required this.apiClient});

  Future<UserModel> signUp(url , Map<String, String> body)async{
    var response = await apiClient.post(url, body);
    return UserModel.fromJson(jsonDecode(response.body));
  }
}