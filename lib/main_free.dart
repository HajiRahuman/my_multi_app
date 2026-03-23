import 'package:flutter/material.dart';
import 'app_config.dart';
import 'main.dart';

void main() {
  AppConfig.init(AppConfig(
    appName: "Free App",
    companyName: "Free Company",
    flavor: "free",
  ));
  runApp(MyApp());
}
