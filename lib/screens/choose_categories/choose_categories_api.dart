import 'dart:convert';

import 'package:letz_go/model/categoryModel.dart';
import 'package:letz_go/service/api_service.dart';

class ChooseCategoriesApi{
  final ApiService? apiClient;

  ChooseCategoriesApi({required this.apiClient});

  Future<CategoriesModel> chooseCategories(url)async{
    var response = await apiClient?.get(url);
    return CategoriesModel.fromJson(jsonDecode(response!.body));
  }
}