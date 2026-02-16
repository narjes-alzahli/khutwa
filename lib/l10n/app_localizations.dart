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
    Locale('en')
  ];

  /// The app name in Arabic
  ///
  /// In ar, this message translates to:
  /// **'خطوة'**
  String get appName;

  /// Welcome message
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بك في خطوة'**
  String get welcome;

  /// Welcome subtitle
  ///
  /// In ar, this message translates to:
  /// **'خطوتك الأولى نحو اللياقة والرفاهية'**
  String get welcomeSubtitle;

  /// Get started button
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الآن'**
  String get getStarted;

  /// Sign in button
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get signIn;

  /// Sign up button
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get signUp;

  /// Email label
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get email;

  /// Password label
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get password;

  /// Phone number label
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get phone;

  /// Name label
  ///
  /// In ar, this message translates to:
  /// **'الاسم'**
  String get name;

  /// Home tab
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get home;

  /// Stats tab
  ///
  /// In ar, this message translates to:
  /// **'الإحصائيات'**
  String get stats;

  /// Community tab
  ///
  /// In ar, this message translates to:
  /// **'المجتمع'**
  String get community;

  /// Profile tab
  ///
  /// In ar, this message translates to:
  /// **'الملف الشخصي'**
  String get profile;

  /// Today's steps label
  ///
  /// In ar, this message translates to:
  /// **'خطوات اليوم'**
  String get todaySteps;

  /// Distance label
  ///
  /// In ar, this message translates to:
  /// **'المسافة'**
  String get distance;

  /// Duration label
  ///
  /// In ar, this message translates to:
  /// **'المدة'**
  String get duration;

  /// Calories label
  ///
  /// In ar, this message translates to:
  /// **'السعرات الحرارية'**
  String get calories;

  /// Start walk button
  ///
  /// In ar, this message translates to:
  /// **'ابدأ المشي'**
  String get startWalk;

  /// Stop walk button
  ///
  /// In ar, this message translates to:
  /// **'إيقاف المشي'**
  String get stopWalk;

  /// Hide map toggle
  ///
  /// In ar, this message translates to:
  /// **'إخفاء الخريطة'**
  String get hideMap;

  /// Show map toggle
  ///
  /// In ar, this message translates to:
  /// **'إظهار الخريطة'**
  String get showMap;

  /// Weekly progress label
  ///
  /// In ar, this message translates to:
  /// **'التقدم الأسبوعي'**
  String get weeklyProgress;

  /// Monthly progress label
  ///
  /// In ar, this message translates to:
  /// **'التقدم الشهري'**
  String get monthlyProgress;

  /// Achievements label
  ///
  /// In ar, this message translates to:
  /// **'الإنجازات'**
  String get achievements;

  /// Walking circles label
  ///
  /// In ar, this message translates to:
  /// **'دوائر المشي'**
  String get walkingCircles;

  /// Join circle button
  ///
  /// In ar, this message translates to:
  /// **'انضم إلى دائرة'**
  String get joinCircle;

  /// Create circle button
  ///
  /// In ar, this message translates to:
  /// **'إنشاء دائرة'**
  String get createCircle;

  /// Settings label
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settings;

  /// Privacy label
  ///
  /// In ar, this message translates to:
  /// **'الخصوصية'**
  String get privacy;

  /// Language label
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get language;

  /// Logout button
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get logout;

  /// Arabic language
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// English language
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get english;

  /// Hide routes toggle
  ///
  /// In ar, this message translates to:
  /// **'إخفاء المسارات'**
  String get hideRoutes;

  /// Private account toggle
  ///
  /// In ar, this message translates to:
  /// **'حساب خاص'**
  String get privateAccount;

  /// Kilometers unit
  ///
  /// In ar, this message translates to:
  /// **'كم'**
  String get km;

  /// Meters unit
  ///
  /// In ar, this message translates to:
  /// **'م'**
  String get m;

  /// Hours unit
  ///
  /// In ar, this message translates to:
  /// **'ساعات'**
  String get hours;

  /// Minutes unit
  ///
  /// In ar, this message translates to:
  /// **'دقائق'**
  String get minutes;

  /// Seconds unit
  ///
  /// In ar, this message translates to:
  /// **'ثواني'**
  String get seconds;

  /// Timeline / feed section
  ///
  /// In ar, this message translates to:
  /// **'الجدول الزمني'**
  String get timeline;

  /// Like button
  ///
  /// In ar, this message translates to:
  /// **'إعجاب'**
  String get like;

  /// Comments label
  ///
  /// In ar, this message translates to:
  /// **'تعليقات'**
  String get comments;

  /// My Circles section
  ///
  /// In ar, this message translates to:
  /// **'دوائري'**
  String get myCircles;

  /// Explore section
  ///
  /// In ar, this message translates to:
  /// **'استكشاف'**
  String get explore;

  /// Members count label
  ///
  /// In ar, this message translates to:
  /// **'أعضاء'**
  String get members;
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
      'that was used.');
}
