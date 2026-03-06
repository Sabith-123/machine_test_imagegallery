import 'package:flutter/material.dart';
import 'package:flutter_meachine_text_imagegallery/viewmodels/image_provider.dart';
import 'package:flutter_meachine_text_imagegallery/views/home.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
   MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) {
            return ImageProviders()..getData(context);
          },
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}
