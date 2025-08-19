import 'dart:convert';

import 'package:letz_go/model/events_model.dart';
import 'package:letz_go/service/api_service.dart';

class HomeScreenApi{
  final ApiService? apiClient;

  HomeScreenApi({required this.apiClient});

  Future<EventsModel> homeEventList(url)async{
    var response = await apiClient?.get(url);
    return EventsModel.fromJson(jsonDecode(response!.body));
  }
}