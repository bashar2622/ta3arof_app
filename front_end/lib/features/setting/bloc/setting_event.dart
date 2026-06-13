part of 'setting_bloc.dart';

abstract class SettingEvent extends Equatable {
  const SettingEvent();

  @override
  List<Object> get props => [];
}

class DarkLightModeEvent extends SettingEvent {
  const DarkLightModeEvent({required this.isDarkMode});
  final bool isDarkMode;
}

class ChangeLanguage extends SettingEvent {
  const ChangeLanguage(this.languageCode);
  final String languageCode;
}
