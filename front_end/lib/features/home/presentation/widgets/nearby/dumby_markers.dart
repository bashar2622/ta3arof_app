// بيانات وهمية للتجربة (بكرة بتبدلها ببيانات الـ Bloc)
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:ta3arof/features/home/presentation/widgets/nearby/user_marker.dart';

List<Marker> getDummyMarkers() {
  return [
    Marker(
      point: const LatLng(34.78, 36.29),
      width: 60,
      height: 60,
      child: buildUserMarker("assets/images/profile.jpg", true, true, true),
    ),
    Marker(
      point: const LatLng(34.76, 36.27),
      width: 60,
      height: 60,
      child: buildUserMarker('assets/images/profile.jpg', false, false, true),
    ),
  ];
}
