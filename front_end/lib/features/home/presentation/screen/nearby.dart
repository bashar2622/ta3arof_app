import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:ta3arof/features/home/presentation/widgets/nearby/location_loading.dart';
import 'package:ta3arof/features/home/presentation/widgets/nearby/nearby_body.dart';

class NearbyMapScreen extends StatefulWidget {
  const NearbyMapScreen({super.key});

  @override
  State<NearbyMapScreen> createState() => _NearbyMapScreenState();
}

class _NearbyMapScreenState extends State<NearbyMapScreen> {
  LatLng? userLocation;
  bool isLocationLoading = true;
  String? errorMessage;

  final LatLng _fallbackLocation = const LatLng(34.7734605, 36.2834189);

  @override
  void initState() {
    super.initState();
    _fetchUserLocation();
  }

  Future<void> _fetchUserLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() {
          errorMessage = "يرجى تفعيل الصلاحيات من الإعدادات";
          isLocationLoading = false;
        });
        return;
      }

      final pos = await Geolocator.getCurrentPosition();
      if (!mounted) return;

      setState(() {
        userLocation = LatLng(pos.latitude, pos.longitude);
        isLocationLoading = false;
      });
    } catch (e) {
      setState(() {
        isLocationLoading = false;
        userLocation = _fallbackLocation;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return userLocation == null
        ? LocationLoadingView()
        : NearbyBody(
            fallbackLocation: _fallbackLocation,
            myLocation: userLocation!,
          );
  }

  bool get wantKeepAlive => true;
}
