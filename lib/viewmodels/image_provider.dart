import 'package:flutter/material.dart';
import 'package:flutter_meachine_text_imagegallery/core/apiservice.dart';
import 'package:flutter_meachine_text_imagegallery/models/imageModel.dart';

class ImageProviders extends ChangeNotifier {
  List<Imagemodel> imagesList = [];
  bool isload = false;
  Future<void> getData(context) async {
    try {
      isload = true;
      notifyListeners();
      imagesList = await Apiservice().fetchimage();
     
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('${e}')));
    }finally{
       isload = false;
      notifyListeners();
    }
  }
}
