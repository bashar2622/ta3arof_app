import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_marker_cluster/flutter_map_marker_cluster.dart';
import 'package:latlong2/latlong.dart';
import 'package:ta3arof/features/home/presentation/screen/bloc/home_bloc.dart';
import 'package:ta3arof/features/home/presentation/widgets/nearby/clusters.dart';
import 'package:ta3arof/features/home/presentation/widgets/nearby/user_marker.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart';

class NearbyBody extends StatefulWidget {
  final LatLng fallbackLocation;
  final LatLng myLocation;
  const NearbyBody({
    super.key,
    required this.fallbackLocation,
    required this.myLocation,
  });

  @override
  State<NearbyBody> createState() => _NearbyBodyState();
}

class _NearbyBodyState extends State<NearbyBody> with TickerProviderStateMixin {
  late final MapController _mapController;
  // إحداثيات افتراضية في حال فشل الوصول للموقع (مثلاً وسط دمشق أو منطقتك)

  @override
  void initState() {
    super.initState();
    _mapController = MapController();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _animatedMapMove(widget.myLocation, 15);
    });
    context.read<HomeBloc>().add(GetNearbyDataEvent());
  }

  // دالة احترافية لتحريك الخريطة بنعومة
  void _animatedMapMove(LatLng destLocation, double destZoom) {
    final latTween = Tween<double>(
      begin: _mapController.camera.center.latitude,
      end: destLocation.latitude,
    );
    final lngTween = Tween<double>(
      begin: _mapController.camera.center.longitude,
      end: destLocation.longitude,
    );
    final zoomTween = Tween<double>(
      begin: _mapController.camera.zoom,
      end: destZoom,
    );

    final controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    final animation = CurvedAnimation(
      parent: controller,
      curve: Curves.fastOutSlowIn,
    );

    controller.addListener(() {
      _mapController.move(
        LatLng(latTween.evaluate(animation), lngTween.evaluate(animation)),
        zoomTween.evaluate(animation),
      );
    });
    animation.addStatusListener((status) {
      if (status == AnimationStatus.completed) controller.dispose();
    });
    controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: widget.fallbackLocation,
        initialZoom: 14,
        minZoom: 5,
      ),
      children: [
        TileLayer(
          userAgentPackageName: 'com_ta3arof.app',
          urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
          subdomains: const ['a', 'b', 'c'],
        ),
        BlocConsumer<HomeBloc, HomeState>(
          listener: (context, state) {
            if (state.nearbyStatus == RequestStatus.loading) {
              LoadingDialog.show(context);
            }
            if (state.nearbyStatus != RequestStatus.loading) {
              LoadingDialog.hide(context);
            }
          },
          builder: (context, state) {
            return Stack(
              children: [
                MarkerLayer(
                  markers: [
                    Marker(
                      point: widget.myLocation,
                      width: 40,
                      height: 40,
                      child:
                          const Icon(
                                Icons.my_location,
                                color: Colors.blue,
                                size: 30,
                              )
                              .animate(onPlay: (c) => c.repeat())
                              .scaleXY(
                                begin: 0.8,
                                end: 1.2,
                                duration: 1.seconds,
                                curve: Curves.easeInOut,
                              )
                              .then()
                              .fadeOut(duration: 500.ms),
                    ),
                  ],
                ),
                if (state.nearbyUsers != null)
                  MarkerClusterLayerWidget(
                    options: MarkerClusterLayerOptions(
                      maxClusterRadius: 120,
                      size: const Size(45, 45),
                      markers: state.nearbyUsers!.data
                          .map(
                            (e) => Marker(
                              point: LatLng(e.profile!.lat, e.profile!.long),
                              width: 60,
                              height: 60,
                              child: buildUserMarker(
                                e.profile!.avatar,
                                true,
                                true,
                                true,
                              ),
                            ),
                          )
                          .toList(),
                      builder: (context, markers) =>
                          buildClusterIndicator(markers),
                    ),
                  ),
              ],
            );
          },
        ),

        // BlocConsumer<HomeBloc, HomeState>(
        //   listener: (context, state) {},
        //   builder: (context, state) {

        //     if (state.nearbyStatus == RequestStatus.empty) {
        //       return NoUsersBottomSheet();
        //     } else if (state.nearbyStatus == RequestStatus.failure) {
        //       return UsersErrorOverlay(
        //         message: state.nearbyErrorMessage,
        //         onRetry: () {
        //           context.read<HomeBloc>().add(GetNearbyDataEvent());
        //         },
        //       );
        //     }
        //     return SizedBox.shrink();
        //   },
        // ),
      ],
    );
  }
}
