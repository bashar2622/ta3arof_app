// ignore: depend_on_referenced_packages
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/core/error/failure.dart';
import 'package:ta3arof/features/home/data/models/home_model.dart';
import 'package:ta3arof/features/home/domain/usecases/home_usecase.dart';
import 'package:ta3arof/features/home/domain/usecases/nearby_usecase.dart';

// نفترض أن هذا هو الموديل الخاص بك
// import 'package:ta3arof/features/home/data/models/home_model.dart';

part 'home_bloc.freezed.dart'; // إذا كنت تستخدم freezed

// --------------------------------------------------------------------------
// 1. الأهداف (Events)
// --------------------------------------------------------------------------
abstract class HomeEvent {
  const HomeEvent();
}

class HomeGetDataEvent extends HomeEvent {
  final bool
  isRefresh; // لتحديد إذا كنا سنظهر Shimmer أو مجرد Refresh Indicator
  const HomeGetDataEvent({this.isRefresh = false});
}

class GetUserLocationEvent extends HomeEvent {}

class GetNearbyDataEvent extends HomeEvent {
  const GetNearbyDataEvent();
}

// --------------------------------------------------------------------------
// 2. الحالات (States)
// --------------------------------------------------------------------------
enum RequestStatus { initial, loading, success, failure, empty, offline }

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    // حالة تاب "كل المستخدمين" وبياناته
    @Default(RequestStatus.initial) RequestStatus allUsersStatus,
    HomeModel? allUsers,
    String? allUsersErrorMessage,

    // حالة تاب "المستخدمين القريبين" وبياناته
    @Default(RequestStatus.initial) RequestStatus nearbyStatus,
    HomeModel? nearbyUsers,
    String? nearbyErrorMessage,

    // // حالة تاب "المطابقات" وبياناته
    @Default(RequestStatus.initial) RequestStatus matchedStatus,
    HomeModel? matchedUsers,
    String? matchedErrorMessage,

    @Default(RequestStatus.initial) RequestStatus locationStatus,
    // متغيرات عامة (اختياري)
    @Default(false) bool isNoInternet,
  }) = _HomeState;
}

// --------------------------------------------------------------------------
// 3. المحرك (Bloc)
// --------------------------------------------------------------------------
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetAllUserUsecase homeUsecase;
  final NearbyUsecase nearbyUsecase;
  HomeBloc(this.homeUsecase, this.nearbyUsecase) : super(const HomeState()) {
    on<HomeGetDataEvent>((event, emit) async {
      if (!event.isRefresh) {
        emit(state.copyWith(allUsersStatus: RequestStatus.loading));
      }

      final result = await homeUsecase.call();
      result.fold(
        (l) {
          if (l is OfflineFailure) {
            return emit(
              state.copyWith(
                allUsersStatus: RequestStatus.offline,
                isNoInternet: true,
                allUsersErrorMessage: l.message,
              ),
            );
          } else {
            return emit(
              state.copyWith(
                allUsersStatus: RequestStatus.failure,
                allUsersErrorMessage: l.message,
              ),
            );
          }
        },
        (r) {
          if (r.data.isEmpty) {
            return emit(
              state.copyWith(
                allUsersStatus: RequestStatus.success,
                allUsers: r,
              ),
            );
          }
          return emit(
            state.copyWith(allUsersStatus: RequestStatus.success, allUsers: r),
          );
        },
      );
    });
    on<GetNearbyDataEvent>((event, emit) async {
      emit(state.copyWith(nearbyStatus: RequestStatus.loading));
      final result = await homeUsecase.call();
      result.fold(
        (l) {
          if (l is OfflineFailure) {
            return emit(
              state.copyWith(
                nearbyStatus: RequestStatus.failure,
                isNoInternet: true,
                nearbyErrorMessage: l.message,
              ),
            );
          } else {
            return emit(
              state.copyWith(
                nearbyStatus: RequestStatus.failure,
                nearbyErrorMessage: l.message,
              ),
            );
          }
        },
        (r) {
          Logger().i(r.data);
          if (r.data.isEmpty) {
            return emit(
              state.copyWith(nearbyStatus: RequestStatus.empty, nearbyUsers: r),
            );
          }
          return emit(
            state.copyWith(nearbyStatus: RequestStatus.success, nearbyUsers: r),
          );
        },
      );
    });
    on<GetUserLocationEvent>((event, emit) async {
      emit(state.copyWith(locationStatus: RequestStatus.loading));
      try {
        LocationPermission permission = await Geolocator.checkPermission();

        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }

        if (permission == LocationPermission.deniedForever) {
          emit(
            state.copyWith(
              locationStatus: RequestStatus.failure,
              nearbyErrorMessage: "يرجى تفعيل الصلاحيات من الإعدادات",
            ),
          );
          return;
        }

        final pos = await Geolocator.getCurrentPosition();

        final latLng = LatLng(pos.latitude, pos.longitude);
        add(GetNearbyDataEvent());

        emit(state.copyWith(locationStatus: RequestStatus.success));
      } catch (e) {
        return emit(
          state.copyWith(
            locationStatus: RequestStatus.failure,
            nearbyErrorMessage: "فشل في جلب الموقع",
          ),
        );
      }
    });
  }
}
