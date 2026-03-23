import 'package:flutter/material.dart';
import 'app_config.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final config = AppConfig.instance;

    return MaterialApp(
      title: config.appName,
      home: Scaffold(
        appBar: AppBar(title: Text(config.appName)),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Welcome to ${config.appName}!"),
              SizedBox(height: 8),
              Text("Powered by ${config.companyName}"),
              SizedBox(height: 8),
              Text("Flavor: ${config.flavor}"),
            ],
          ),
        ),
      ),
    );
  }
}
