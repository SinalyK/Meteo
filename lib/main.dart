import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:meteo/views/home_view.dart';

void main() {
  //Assurer l'init
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        textTheme: TextTheme(
          headlineLarge: const TextStyle(
            fontSize: 75,
            fontWeight: FontWeight.bold,
            color: Colors.lightBlue,
          ),
          headlineMedium: TextStyle(fontSize: 30,color: Theme.of(context).primaryColorDark),
          headlineSmall: const TextStyle(fontSize: 20,fontStyle: FontStyle.italic)
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeView(),
    );
  }
}
