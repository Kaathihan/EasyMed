import 'package:latlong2/latlong.dart';

/// API keys are injected at build time so they never live in source control:
///   flutter run \
///     --dart-define=MAPBOX_ACCESS_TOKEN=pk.xxx \
///     --dart-define=GOOGLE_MAPS_API_KEY=AIza...
class AppConstants {
  static const String mapBoxAccessToken =
      String.fromEnvironment('MAPBOX_ACCESS_TOKEN');

  static const String mapBoxStyleID =
      "https://api.mapbox.com/styles/v1/fadichamas/clb45ix76000g15pizufki2kb/tiles/256/{z}/{x}/{y}@2x?access_token=$mapBoxAccessToken";

  static const String googleToken =
      String.fromEnvironment('GOOGLE_MAPS_API_KEY');
}
