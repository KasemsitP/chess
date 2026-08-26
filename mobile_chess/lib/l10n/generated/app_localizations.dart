import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_th.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('en'),
    Locale('th'),
  ];

  /// No description provided for @navPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get navPlay;

  /// No description provided for @navPuzzles.
  ///
  /// In en, this message translates to:
  /// **'Puzzles'**
  String get navPuzzles;

  /// No description provided for @navFriends.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get navFriends;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @sectionTimeControl.
  ///
  /// In en, this message translates to:
  /// **'TIME CONTROL'**
  String get sectionTimeControl;

  /// No description provided for @challengeAFriend.
  ///
  /// In en, this message translates to:
  /// **'Challenge a friend'**
  String get challengeAFriend;

  /// No description provided for @dailyPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Daily puzzle'**
  String get dailyPuzzle;

  /// No description provided for @sectionRecentGames.
  ///
  /// In en, this message translates to:
  /// **'RECENT GAMES'**
  String get sectionRecentGames;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @quickMatch.
  ///
  /// In en, this message translates to:
  /// **'Quick match'**
  String get quickMatch;

  /// No description provided for @statsWinRate.
  ///
  /// In en, this message translates to:
  /// **'Win rate'**
  String get statsWinRate;

  /// No description provided for @statsStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get statsStreak;

  /// No description provided for @statsSummary.
  ///
  /// In en, this message translates to:
  /// **'{wins}W · {draws}D · {losses}L · {total} games'**
  String statsSummary(int wins, int draws, int losses, int total);

  /// No description provided for @puzzleRatingStreak.
  ///
  /// In en, this message translates to:
  /// **'Puzzle rating {rating} · {streak}-day streak'**
  String puzzleRatingStreak(int rating, int streak);

  /// No description provided for @startTodaysPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Start today\'s puzzle'**
  String get startTodaysPuzzle;

  /// No description provided for @puzzleStatusMateIn.
  ///
  /// In en, this message translates to:
  /// **'White to move · mate in {n}'**
  String puzzleStatusMateIn(int n);

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @hint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hint;

  /// No description provided for @sectionTraining.
  ///
  /// In en, this message translates to:
  /// **'TRAINING'**
  String get sectionTraining;

  /// No description provided for @trainingEndgameDrills.
  ///
  /// In en, this message translates to:
  /// **'Endgame drills · {count} sets'**
  String trainingEndgameDrills(int count);

  /// No description provided for @trainingOpeningTrainer.
  ///
  /// In en, this message translates to:
  /// **'Opening trainer · {opening}'**
  String trainingOpeningTrainer(String opening);

  /// No description provided for @trainingTacticsRush.
  ///
  /// In en, this message translates to:
  /// **'Tactics rush · {minutes} min'**
  String trainingTacticsRush(int minutes);

  /// No description provided for @friendsTitle.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get friendsTitle;

  /// No description provided for @onlineNow.
  ///
  /// In en, this message translates to:
  /// **'{count} online now'**
  String onlineNow(int count);

  /// No description provided for @challengesYou.
  ///
  /// In en, this message translates to:
  /// **'{name} challenges you'**
  String challengesYou(String name);

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @sectionAllFriends.
  ///
  /// In en, this message translates to:
  /// **'ALL FRIENDS'**
  String get sectionAllFriends;

  /// No description provided for @challenge.
  ///
  /// In en, this message translates to:
  /// **'Challenge'**
  String get challenge;

  /// No description provided for @statusOnline.
  ///
  /// In en, this message translates to:
  /// **'online'**
  String get statusOnline;

  /// No description provided for @statusInGame.
  ///
  /// In en, this message translates to:
  /// **'in game'**
  String get statusInGame;

  /// No description provided for @statusOffline.
  ///
  /// In en, this message translates to:
  /// **'offline'**
  String get statusOffline;

  /// No description provided for @ratingChartTitle.
  ///
  /// In en, this message translates to:
  /// **'BLITZ RATING · {days} DAYS'**
  String ratingChartTitle(int days);

  /// No description provided for @statWins.
  ///
  /// In en, this message translates to:
  /// **'Wins'**
  String get statWins;

  /// No description provided for @statDraws.
  ///
  /// In en, this message translates to:
  /// **'Draws'**
  String get statDraws;

  /// No description provided for @statLosses.
  ///
  /// In en, this message translates to:
  /// **'Losses'**
  String get statLosses;

  /// No description provided for @sectionAchievements.
  ///
  /// In en, this message translates to:
  /// **'ACHIEVEMENTS'**
  String get sectionAchievements;

  /// No description provided for @moreCount.
  ///
  /// In en, this message translates to:
  /// **'{count} more'**
  String moreCount(int count);

  /// No description provided for @sectionLastPosition.
  ///
  /// In en, this message translates to:
  /// **'LAST POSITION'**
  String get sectionLastPosition;

  /// No description provided for @monthMay.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get monthMay;

  /// No description provided for @monthJun.
  ///
  /// In en, this message translates to:
  /// **'Jun'**
  String get monthJun;

  /// No description provided for @monthJul.
  ///
  /// In en, this message translates to:
  /// **'Jul'**
  String get monthJul;

  /// No description provided for @monthAug.
  ///
  /// In en, this message translates to:
  /// **'Aug'**
  String get monthAug;

  /// No description provided for @vsOpponent.
  ///
  /// In en, this message translates to:
  /// **'vs {name}'**
  String vsOpponent(String name);

  /// No description provided for @wonByCheckmateOnMove.
  ///
  /// In en, this message translates to:
  /// **'Won by checkmate on move {move}'**
  String wonByCheckmateOnMove(int move);

  /// No description provided for @openReplay.
  ///
  /// In en, this message translates to:
  /// **'Open replay'**
  String get openReplay;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @sectionBoardTheme.
  ///
  /// In en, this message translates to:
  /// **'BOARD THEME'**
  String get sectionBoardTheme;

  /// No description provided for @boardThemeSlate.
  ///
  /// In en, this message translates to:
  /// **'Slate'**
  String get boardThemeSlate;

  /// No description provided for @boardThemeWood.
  ///
  /// In en, this message translates to:
  /// **'Wood'**
  String get boardThemeWood;

  /// No description provided for @boardThemeHighContrast.
  ///
  /// In en, this message translates to:
  /// **'High contrast'**
  String get boardThemeHighContrast;

  /// No description provided for @sectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'APPEARANCE'**
  String get sectionAppearance;

  /// No description provided for @appearanceDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get appearanceDark;

  /// No description provided for @appearanceLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get appearanceLight;

  /// No description provided for @moveSoundsTitle.
  ///
  /// In en, this message translates to:
  /// **'Move & capture sounds'**
  String get moveSoundsTitle;

  /// No description provided for @moveSoundsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Distinct tone for check and mate'**
  String get moveSoundsSubtitle;

  /// No description provided for @hapticFeedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Haptic feedback'**
  String get hapticFeedbackTitle;

  /// No description provided for @hapticFeedbackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On illegal move and low clock'**
  String get hapticFeedbackSubtitle;

  /// No description provided for @sectionAccount.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT'**
  String get sectionAccount;

  /// No description provided for @profileAndUsername.
  ///
  /// In en, this message translates to:
  /// **'Profile & username'**
  String get profileAndUsername;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @blockedPlayers.
  ///
  /// In en, this message translates to:
  /// **'Blocked players'**
  String get blockedPlayers;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @sectionLanguage.
  ///
  /// In en, this message translates to:
  /// **'LANGUAGE'**
  String get sectionLanguage;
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
      <String>['en', 'th'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'th':
      return AppLocalizationsTh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
