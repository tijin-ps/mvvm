import 'package:flutter/cupertino.dart';
import 'package:mvvm/models/User.dart';
import 'package:mvvm/models/resp_all_products.dart';
import 'package:stacked/stacked.dart';

import '../../../app/utils.dart';

class HomeViewModel extends BaseViewModel {
  User user;

  HomeViewModel(this.user);

  List<Data>? productlist = [];
  Future<bool> getdata() async {
    setBusy(true); // show loader
    try {
      productlist = await apiservice.getproducts() ?? [];
      setBusy(false);
      notifyListeners();
    } catch (e) {
      debugPrint('Login error: $e');
      setBusy(false);
    } finally {
      setBusy(false); // hide loader
    }
    return false;
  }
}
