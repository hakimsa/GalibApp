
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:galibebe/routas/Routas.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: kIsWeb
        ? const FirebaseOptions(
            apiKey: 'AIzaSyAMwzOVcjOnng5y9Pa35UUrgBjg7pjeTcg',
            appId: '1:277384668456:web:af2f9afd5506761a725c1d',
            messagingSenderId: '277384668456',
            projectId: 'galibebe-162df',
            authDomain: 'galibebe-162df.firebaseapp.com',
            databaseURL: 'https://galibebe-162df.firebaseio.com',
            storageBucket: 'galibebe-162df.firebasestorage.app',
            measurementId: 'G-TVEKQPSB92',
          )
        : null,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
debugShowCheckedModeBanner: false,
        initialRoute: 'homePage',
        routes: getApplicationRoutes(),
        theme: ThemeData(
          // Define the default brightness and colors.
         // brightness: Brightness.dark,
         primaryColor: Colors.cyan,


          // Define the default font family.
          fontFamily: 'Georgia',

          // Define the default TextTheme. Use this to specify the default
          // text styling for headlines, titles, bodies of text, and more.
          textTheme: TextTheme(
            displayLarge: TextStyle(fontSize: 72.0, fontWeight: FontWeight.bold),
            titleLarge: TextStyle(fontSize: 36.0, fontStyle: FontStyle.italic),
            bodyMedium: TextStyle(fontSize: 14.0, fontFamily: 'Hind'),
          ),
        )
    );
  }
}
