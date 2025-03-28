import 'package:camille_teste_1/app/galery/repositories/marvel_repository.dart';
import 'package:camille_teste_1/app/galery/screens/splash_screen.dart';
import 'package:camille_teste_1/dependence_injection/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:camille_teste_1/app/galery/provider/character_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupServiceLocator();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CharacterProvider(
            serviceLocator.get<MarvelRepository>(),
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
