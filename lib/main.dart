import 'package:flutter/material.dart';
import 'package:flutter_crypto_mvvm_application/Dependency%20injection/service_locator.dart';
import 'package:flutter_crypto_mvvm_application/view/coinlist_screen.dart';

void main() {
  initServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: CoinlistScreen());
  }
}
