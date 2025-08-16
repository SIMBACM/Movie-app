import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:movie_app/view/home.dart';
import 'package:movie_app/viewmodel/Provider/movieprovider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => Movieprovider())],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Home()),
    );
  }
}
