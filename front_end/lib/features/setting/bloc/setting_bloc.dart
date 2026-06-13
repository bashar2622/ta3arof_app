import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'setting_event.dart';
part 'setting_state.dart';

class SettingBloc extends Bloc<SettingEvent, SettingState> {
  SettingBloc()
    : super(
        const SettingState(
          locale: Locale('ar'),
          isDarkMode: false,
          settingStateStatus: SettingStateStatus.none,
        ),
      ) {
    on<DarkLightModeEvent>((event, emit) async {
      emit(
        state.copyWith(
          isDarkMode: event.isDarkMode,
          settingStateStatus: SettingStateStatus.loading,
        ),
      );
      await Future.delayed(Duration(seconds: 1));
      emit(state.copyWith(settingStateStatus: SettingStateStatus.success));
    });
    on<ChangeLanguage>((event, emit) async {
      emit(
        state.copyWith(
          locale: Locale(event.languageCode),
          settingStateStatus: SettingStateStatus.loading,
        ),
      );
      await Future.delayed(Duration(seconds: 1));
      emit(state.copyWith(settingStateStatus: SettingStateStatus.success));
    });
  }
}
