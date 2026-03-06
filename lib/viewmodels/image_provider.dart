import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_meachine_text_imagegallery/core/apiservice.dart';
import 'package:flutter_meachine_text_imagegallery/models/imageModel.dart';

class ImageProviders extends ChangeNotifier {
  List<Imagemodel> imagesList = [];
  bool isload = false;
  String? error;
  Future<void> getData() async {
    try {
      isload = true;
      error=null;
      notifyListeners();
      final checkconnetivityresult=await Connectivity().checkConnectivity();
      if(checkconnetivityresult.contains(ConnectivityResult.none)){
        throw Exception('No Internet Connection Please Connect to in');
      }
      imagesList = await Apiservice().fetchimage();
     
    } catch (e) {
     error=e.toString();
    }finally{
       isload = false;
      notifyListeners();
    }
  }
}
