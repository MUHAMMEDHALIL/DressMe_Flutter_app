import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:dressme_app/firebase_options.dart';
import 'package:dressme_app/global/global.dart';
import 'package:dressme_app/screen/splash_screen.dart';
import 'package:dressme_app/services/weather.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  sharedPreferences = await SharedPreferences.getInstance();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WeatherData()),
        //ChangeNotifierProvider(create: (_) => KiyafetlerDataProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MySplashScreen(),
      ),
    ),
  );
}