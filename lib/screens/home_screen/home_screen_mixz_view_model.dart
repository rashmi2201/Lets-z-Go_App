
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:letz_go/model/events_model.dart';
import 'package:letz_go/screens/home_screen/home_screen_mixz_api.dart';
import 'package:letz_go/service/api_service.dart';
import 'package:letz_go/service/api_url.dart';


class HomeScreenMixzViewModel with ChangeNotifier {
  BuildContext? context;

  HomeScreenApi? api;

  bool loading = false;

  List<Data>? events;

  void setLoading(bool value) {
    loading = value;
    notifyListeners();
  }

  void init(BuildContext context) {
    this.context = context;
    api = HomeScreenApi(apiClient: ApiService());
    getHomeEvents();
  }

  void getHomeEvents() async {
    setLoading(true);
    try {
      EventsModel response = await api!.homeEventList(
          ApiUrl.homeEvents);
      if (response.status == "success") {
        events = response.data;
        notifyListeners();
        print("success");
      }else{
        print("false");
      }
    } catch(e){
      print(e);
    } finally{
      setLoading(false);
    }
  }
}
