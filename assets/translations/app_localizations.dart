import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'translations/app_localizations.dart';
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
  static const List<Locale> supportedLocales = <Locale>[];

  /// No description provided for @app_name.
  ///
  /// In en, this message translates to:
  /// **'KrushiMitra'**
  String get app_name;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Protecting your crops with AI'**
  String get tagline;

  /// No description provided for @get_started.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get get_started;

  /// No description provided for @team_label.
  ///
  /// In en, this message translates to:
  /// **'Development Team'**
  String get team_label;

  /// No description provided for @nav_scan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get nav_scan;

  /// No description provided for @nav_history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get nav_history;

  /// No description provided for @nav_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get nav_settings;

  /// No description provided for @scan_title.
  ///
  /// In en, this message translates to:
  /// **'Plant Scanner'**
  String get scan_title;

  /// No description provided for @scan_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Capture or upload a plant photo to identify diseases instantly.'**
  String get scan_subtitle;

  /// No description provided for @scan_camera.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get scan_camera;

  /// No description provided for @scan_gallery.
  ///
  /// In en, this message translates to:
  /// **'From Gallery'**
  String get scan_gallery;

  /// No description provided for @scan_hint.
  ///
  /// In en, this message translates to:
  /// **'Center the leaf in the frame for best results.'**
  String get scan_hint;

  /// No description provided for @scan_another.
  ///
  /// In en, this message translates to:
  /// **'Scan Another Plant'**
  String get scan_another;

  /// No description provided for @analyzing_title.
  ///
  /// In en, this message translates to:
  /// **'Analyzing your plant...'**
  String get analyzing_title;

  /// No description provided for @analyzing_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Identifying symptoms and environmental factors'**
  String get analyzing_subtitle;

  /// No description provided for @results_title.
  ///
  /// In en, this message translates to:
  /// **'Detection Results'**
  String get results_title;

  /// No description provided for @results_plant.
  ///
  /// In en, this message translates to:
  /// **'Plant'**
  String get results_plant;

  /// No description provided for @results_disease.
  ///
  /// In en, this message translates to:
  /// **'Disease Detected'**
  String get results_disease;

  /// No description provided for @results_severity.
  ///
  /// In en, this message translates to:
  /// **'Severity'**
  String get results_severity;

  /// No description provided for @results_symptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptoms'**
  String get results_symptoms;

  /// No description provided for @results_treatment.
  ///
  /// In en, this message translates to:
  /// **'Treatment Plan'**
  String get results_treatment;

  /// No description provided for @results_prevention.
  ///
  /// In en, this message translates to:
  /// **'Prevention Tips'**
  String get results_prevention;

  /// No description provided for @results_save_success.
  ///
  /// In en, this message translates to:
  /// **'Result saved to history'**
  String get results_save_success;

  /// No description provided for @results_save_error.
  ///
  /// In en, this message translates to:
  /// **'Failed to save result'**
  String get results_save_error;

  /// No description provided for @history_title.
  ///
  /// In en, this message translates to:
  /// **'Scan History'**
  String get history_title;

  /// No description provided for @history_empty.
  ///
  /// In en, this message translates to:
  /// **'No scans yet. Scan your first plant!'**
  String get history_empty;

  /// No description provided for @history_empty_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your plant scan results will appear here.'**
  String get history_empty_subtitle;

  /// No description provided for @history_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get history_delete;

  /// No description provided for @history_scanned_on.
  ///
  /// In en, this message translates to:
  /// **'Scanned on'**
  String get history_scanned_on;

  /// No description provided for @settings_title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings_title;

  /// No description provided for @settings_language.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get settings_language;

  /// No description provided for @settings_language_sub.
  ///
  /// In en, this message translates to:
  /// **'English, Hindi, Spanish, Marathi'**
  String get settings_language_sub;

  /// No description provided for @settings_about.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get settings_about;

  /// No description provided for @settings_about_sub.
  ///
  /// In en, this message translates to:
  /// **'App version and mission'**
  String get settings_about_sub;

  /// No description provided for @settings_version.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0 (Build 100)'**
  String get settings_version;

  /// No description provided for @settings_notifications.
  ///
  /// In en, this message translates to:
  /// **'App Notifications'**
  String get settings_notifications;

  /// No description provided for @settings_notifications_sub.
  ///
  /// In en, this message translates to:
  /// **'Manage alerts and reminders'**
  String get settings_notifications_sub;

  /// No description provided for @language_title.
  ///
  /// In en, this message translates to:
  /// **'Choose Language'**
  String get language_title;

  /// No description provided for @language_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Select your preferred language'**
  String get language_subtitle;

  /// No description provided for @language_english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get language_english;

  /// No description provided for @language_hindi.
  ///
  /// In en, this message translates to:
  /// **'हिंदी (Hindi)'**
  String get language_hindi;

  /// No description provided for @language_spanish.
  ///
  /// In en, this message translates to:
  /// **'Español (Spanish)'**
  String get language_spanish;

  /// No description provided for @language_marathi.
  ///
  /// In en, this message translates to:
  /// **'मराठी (Marathi)'**
  String get language_marathi;

  /// No description provided for @language_apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get language_apply;

  /// No description provided for @about_title.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get about_title;

  /// No description provided for @about_body.
  ///
  /// In en, this message translates to:
  /// **'Our mission is to democratize plant care through AI. KrushiMitra provides instant, multilingual disease detection and expert treatment plans to help communities cultivate healthier crops.'**
  String get about_body;

  /// No description provided for @error_no_image.
  ///
  /// In en, this message translates to:
  /// **'Please select an image first.'**
  String get error_no_image;

  /// No description provided for @error_analysis_failed.
  ///
  /// In en, this message translates to:
  /// **'Analysis failed. Please try again.'**
  String get error_analysis_failed;

  /// No description provided for @error_network.
  ///
  /// In en, this message translates to:
  /// **'Network error. Check your connection.'**
  String get error_network;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @severity_low.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get severity_low;

  /// No description provided for @severity_moderate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get severity_moderate;

  /// No description provided for @severity_high.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get severity_high;

  /// No description provided for @severity_critical.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get severity_critical;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
