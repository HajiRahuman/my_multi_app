import 'package:flutter/material.dart';
import 'app_config.dart';
import 'main.dart';

void main() {
  AppConfig.init(AppConfig(
    appName: "Client A App",
    companyName: "Client A Inc.",
    flavor: "clientA",
  ));
  runApp(MyApp());
}
