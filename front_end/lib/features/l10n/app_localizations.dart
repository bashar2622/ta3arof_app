import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;
import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @singOut.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get singOut;
  String get next;
  String get getStarted;
  String get email;
  String get passwordConfirmed;
  String get Password;
  String get name;
  String get logIn;
  String get signUp;
  String get haveAnAccount;
  String get dotNothaveAnAccount;
  String get profile;
  String get chats;
  String get favourites;
  String get loading;
  String get helper;
  String get selectYourPreferLang;
  String get SignUpTitle;
  String get loginTitle;
  String get loginDesc;
  String get SignUpDesc;
  String get getStartedTitle;
  String get getStartedDec;

  /// No description provided for @settings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settings;

  /// No description provided for @darkMode.
  ///
  /// In ar, this message translates to:
  /// **'الوضع الداكن'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In ar, this message translates to:
  /// **'الوضع النهاري'**
  String get lightMode;

  /// No description provided for @language.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get language;

  /// No description provided for @english.
  ///
  /// In ar, this message translates to:
  /// **'الإنجليزية'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @addMedicene.
  ///
  /// In ar, this message translates to:
  /// **'اضافة دواء'**
  String get addMedicene;

  /// No description provided for @home.
  ///
  /// In ar, this message translates to:
  /// **'أدويتي'**
  String get home;

  /// No description provided for @mediceneName.
  ///
  /// In ar, this message translates to:
  /// **'اسم الدواء'**
  String get mediceneName;

  /// No description provided for @recipe.
  ///
  /// In ar, this message translates to:
  /// **'الوصفة'**
  String get recipe;

  /// No description provided for @remindMe.
  ///
  /// In ar, this message translates to:
  /// **'ذكرني'**
  String get remindMe;

  /// No description provided for @choiceDays.
  ///
  /// In ar, this message translates to:
  /// **'اختر الأيام'**
  String get choiceDays;

  /// No description provided for @save.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get save;

  /// No description provided for @example1.
  ///
  /// In ar, this message translates to:
  /// **'م.باراسيتامول'**
  String get example1;

  /// No description provided for @example2.
  ///
  /// In ar, this message translates to:
  /// **'م.مرتبين في اليوم'**
  String get example2;

  /// No description provided for @example3.
  ///
  /// In ar, this message translates to:
  /// **'اختر الوقت'**
  String get example3;

  /// No description provided for @sundey.
  ///
  /// In ar, this message translates to:
  /// **'الأحد'**
  String get sundey;

  /// No description provided for @mondey.
  ///
  /// In ar, this message translates to:
  /// **'الأثنين'**
  String get mondey;

  /// No description provided for @tuesday.
  ///
  /// In ar, this message translates to:
  /// **'الثلاثاء'**
  String get tuesday;

  /// No description provided for @wednsday.
  ///
  /// In ar, this message translates to:
  /// **'الأربعاء'**
  String get wednsday;

  /// No description provided for @thursday.
  ///
  /// In ar, this message translates to:
  /// **'الخميس'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In ar, this message translates to:
  /// **'الجمعة'**
  String get friday;

  /// No description provided for @satarday.
  ///
  /// In ar, this message translates to:
  /// **'السبت'**
  String get satarday;

  /// No description provided for @notification.
  ///
  /// In ar, this message translates to:
  /// **'الاشعارات'**
  String get notification;

  /// No description provided for @aboutApp.
  ///
  /// In ar, this message translates to:
  /// **'حول التطبیق'**
  String get aboutApp;

  /// No description provided for @version.
  ///
  /// In ar, this message translates to:
  /// **'الاصدار 1.7'**
  String get version;

  /// No description provided for @contactUs.
  ///
  /// In ar, this message translates to:
  /// **'تواصل معنا'**
  String get contactUs;

  /// No description provided for @clickhere.
  ///
  /// In ar, this message translates to:
  /// **'انقر'**
  String get clickhere;

  /// No description provided for @fontSize.
  ///
  /// In ar, this message translates to:
  /// **'حچم الخط'**
  String get fontSize;

  /// No description provided for @small.
  ///
  /// In ar, this message translates to:
  /// **'صغیر'**
  String get small;

  /// No description provided for @medium.
  ///
  /// In ar, this message translates to:
  /// **'وسط'**
  String get medium;

  /// No description provided for @large.
  ///
  /// In ar, this message translates to:
  /// **'کبیر'**
  String get large;

  /// No description provided for @policy.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية'**
  String get policy;

  /// No description provided for @aboutAppScreen.
  ///
  /// In ar, this message translates to:
  /// **''**
  String get aboutAppScreen;

  /// No description provided for @policyScreen.
  ///
  /// In ar, this message translates to:
  /// **''**
  String get policyScreen;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
