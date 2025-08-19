
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:letz_go/model/categoryModel.dart';
import 'package:letz_go/screens/choose_categories/choose_categories_api.dart';
import 'package:letz_go/service/api_service.dart';
import 'package:letz_go/service/api_url.dart';


class ChooseCategoriesViewModel with ChangeNotifier {
  BuildContext? context;

  ChooseCategoriesApi? api;

  bool isLoading = false;

  List<Categories>? categories;

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  void init(BuildContext context) {
    this.context = context;
    api = ChooseCategoriesApi(apiClient: ApiService());
    getCategories();
  }

 void getCategories() async {
    setLoading(true);
    try {
      CategoriesModel response = await api!.chooseCategories(
          ApiUrl.chooseCategories);
      if (response.success == true) {
        categories = response.categories;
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
