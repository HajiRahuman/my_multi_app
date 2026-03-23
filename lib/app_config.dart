class AppConfig {
  final String appName;
  final String companyName;
  final String flavor;

  AppConfig({
    required this.appName,
    required this.companyName,
    required this.flavor,
  });

  static late AppConfig instance;

  static void init(AppConfig config) {
    instance = config;
  }
}
