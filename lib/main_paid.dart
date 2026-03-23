import 'package:flutter/material.dart';
import 'app_config.dart';
import 'main.dart';

void main() {
  AppConfig.init(AppConfig(
    appName: "Paid App",
    companyName: "Paid Company",
    flavor: "paid",
  ));
  runApp(MyApp());
}
