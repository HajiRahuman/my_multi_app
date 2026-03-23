import 'package:flutter/material.dart';
import 'app_config.dart';
import 'main.dart';

void main() {
  AppConfig.init(AppConfig(
    appName: "Client B App",
    companyName: "Client B Ltd.",
    flavor: "clientB",
  ));
  runApp(MyApp());
}
