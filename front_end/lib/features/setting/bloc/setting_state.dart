part of 'setting_bloc.dart';

enum SettingStateStatus { loading, success, none }

class SettingState extends Equatable {
  const SettingState({
    required this.isDarkMode,
    required this.locale,
    required this.settingStateStatus,
  });
  final bool isDarkMode;
  final SettingStateStatus settingStateStatus;
  final Locale locale;

  SettingState copyWith({
    bool? isDarkMode,
    Locale? locale,
    required SettingStateStatus settingStateStatus,
  }) {
    return SettingState(
      settingStateStatus: settingStateStatus,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      locale: locale ?? this.locale,
    );
  }

  @override
  List<Object> get props => [locale, isDarkMode, settingStateStatus];
}
