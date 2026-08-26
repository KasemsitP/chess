// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navPlay => 'Play';

  @override
  String get navPuzzles => 'Puzzles';

  @override
  String get navFriends => 'Friends';

  @override
  String get navProfile => 'Profile';

  @override
  String get navSettings => 'Settings';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get sectionTimeControl => 'TIME CONTROL';

  @override
  String get challengeAFriend => 'Challenge a friend';

  @override
  String get dailyPuzzle => 'Daily puzzle';

  @override
  String get sectionRecentGames => 'RECENT GAMES';

  @override
  String get seeAll => 'See all';

  @override
  String get quickMatch => 'Quick match';

  @override
  String get statsWinRate => 'Win rate';

  @override
  String get statsStreak => 'Streak';

  @override
  String statsSummary(int wins, int draws, int losses, int total) {
    return '${wins}W · ${draws}D · ${losses}L · $total games';
  }

  @override
  String puzzleRatingStreak(int rating, int streak) {
    return 'Puzzle rating $rating · $streak-day streak';
  }

  @override
  String get startTodaysPuzzle => 'Start today\'s puzzle';

  @override
  String puzzleStatusMateIn(int n) {
    return 'White to move · mate in $n';
  }

  @override
  String get reset => 'Reset';

  @override
  String get hint => 'Hint';

  @override
  String get sectionTraining => 'TRAINING';

  @override
  String trainingEndgameDrills(int count) {
    return 'Endgame drills · $count sets';
  }

  @override
  String trainingOpeningTrainer(String opening) {
    return 'Opening trainer · $opening';
  }

  @override
  String trainingTacticsRush(int minutes) {
    return 'Tactics rush · $minutes min';
  }

  @override
  String get friendsTitle => 'Friends';

  @override
  String onlineNow(int count) {
    return '$count online now';
  }

  @override
  String challengesYou(String name) {
    return '$name challenges you';
  }

  @override
  String get accept => 'Accept';

  @override
  String get sectionAllFriends => 'ALL FRIENDS';

  @override
  String get challenge => 'Challenge';

  @override
  String get statusOnline => 'online';

  @override
  String get statusInGame => 'in game';

  @override
  String get statusOffline => 'offline';

  @override
  String ratingChartTitle(int days) {
    return 'BLITZ RATING · $days DAYS';
  }

  @override
  String get statWins => 'Wins';

  @override
  String get statDraws => 'Draws';

  @override
  String get statLosses => 'Losses';

  @override
  String get sectionAchievements => 'ACHIEVEMENTS';

  @override
  String moreCount(int count) {
    return '$count more';
  }

  @override
  String get sectionLastPosition => 'LAST POSITION';

  @override
  String get monthMay => 'May';

  @override
  String get monthJun => 'Jun';

  @override
  String get monthJul => 'Jul';

  @override
  String get monthAug => 'Aug';

  @override
  String vsOpponent(String name) {
    return 'vs $name';
  }

  @override
  String wonByCheckmateOnMove(int move) {
    return 'Won by checkmate on move $move';
  }

  @override
  String get openReplay => 'Open replay';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get sectionBoardTheme => 'BOARD THEME';

  @override
  String get boardThemeSlate => 'Slate';

  @override
  String get boardThemeWood => 'Wood';

  @override
  String get boardThemeHighContrast => 'High contrast';

  @override
  String get sectionAppearance => 'APPEARANCE';

  @override
  String get appearanceDark => 'Dark';

  @override
  String get appearanceLight => 'Light';

  @override
  String get moveSoundsTitle => 'Move & capture sounds';

  @override
  String get moveSoundsSubtitle => 'Distinct tone for check and mate';

  @override
  String get hapticFeedbackTitle => 'Haptic feedback';

  @override
  String get hapticFeedbackSubtitle => 'On illegal move and low clock';

  @override
  String get sectionAccount => 'ACCOUNT';

  @override
  String get profileAndUsername => 'Profile & username';

  @override
  String get privacy => 'Privacy';

  @override
  String get blockedPlayers => 'Blocked players';

  @override
  String get signOut => 'Sign out';

  @override
  String get sectionLanguage => 'LANGUAGE';
}
