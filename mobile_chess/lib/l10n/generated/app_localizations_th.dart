// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get navPlay => 'เล่น';

  @override
  String get navPuzzles => 'ปริศนา';

  @override
  String get navFriends => 'เพื่อน';

  @override
  String get navProfile => 'โปรไฟล์';

  @override
  String get navSettings => 'ตั้งค่า';

  @override
  String get greetingEvening => 'สวัสดีตอนเย็น';

  @override
  String get sectionTimeControl => 'ควบคุมเวลา';

  @override
  String get challengeAFriend => 'ท้าเพื่อน';

  @override
  String get dailyPuzzle => 'ปริศนาประจำวัน';

  @override
  String get sectionRecentGames => 'เกมล่าสุด';

  @override
  String get seeAll => 'ดูทั้งหมด';

  @override
  String get quickMatch => 'จับคู่ด่วน';

  @override
  String get statsWinRate => 'อัตราชนะ';

  @override
  String get statsStreak => 'ชนะติดต่อ';

  @override
  String statsSummary(int wins, int draws, int losses, int total) {
    return '${wins}W · ${draws}D · ${losses}L · $total เกม';
  }

  @override
  String puzzleRatingStreak(int rating, int streak) {
    return 'เรตติ้งปริศนา $rating · ต่อเนื่อง $streak วัน';
  }

  @override
  String get startTodaysPuzzle => 'เริ่มปริศนาวันนี้';

  @override
  String puzzleStatusMateIn(int n) {
    return 'ฝ่ายขาวเดิน · รุกฆาตใน $n ตา';
  }

  @override
  String get reset => 'รีเซ็ต';

  @override
  String get hint => 'คำใบ้';

  @override
  String get sectionTraining => 'ฝึกซ้อม';

  @override
  String trainingEndgameDrills(int count) {
    return 'ฝึกเอนด์เกม · $count ชุด';
  }

  @override
  String trainingOpeningTrainer(String opening) {
    return 'ฝึกเปิดเกม · $opening';
  }

  @override
  String trainingTacticsRush(int minutes) {
    return 'ตะลุยแทคติก · $minutes นาที';
  }

  @override
  String get friendsTitle => 'เพื่อน';

  @override
  String onlineNow(int count) {
    return 'ออนไลน์อยู่ $count คน';
  }

  @override
  String challengesYou(String name) {
    return '$name ท้าคุณ';
  }

  @override
  String get accept => 'ยอมรับ';

  @override
  String get sectionAllFriends => 'เพื่อนทั้งหมด';

  @override
  String get challenge => 'ท้าทาย';

  @override
  String get statusOnline => 'ออนไลน์';

  @override
  String get statusInGame => 'กำลังเล่น';

  @override
  String get statusOffline => 'ออฟไลน์';

  @override
  String ratingChartTitle(int days) {
    return 'เรตติ้งบลิตซ์ · $days วัน';
  }

  @override
  String get statWins => 'ชนะ';

  @override
  String get statDraws => 'เสมอ';

  @override
  String get statLosses => 'แพ้';

  @override
  String get sectionAchievements => 'ความสำเร็จ';

  @override
  String moreCount(int count) {
    return 'อีก $count รายการ';
  }

  @override
  String get sectionLastPosition => 'กระดานล่าสุด';

  @override
  String get monthMay => 'พ.ค.';

  @override
  String get monthJun => 'มิ.ย.';

  @override
  String get monthJul => 'ก.ค.';

  @override
  String get monthAug => 'ส.ค.';

  @override
  String vsOpponent(String name) {
    return 'พบกับ $name';
  }

  @override
  String wonByCheckmateOnMove(int move) {
    return 'ชนะด้วยรุกฆาตในตาที่ $move';
  }

  @override
  String get openReplay => 'ดูการเล่นซ้ำ';

  @override
  String get settingsTitle => 'ตั้งค่า';

  @override
  String get sectionBoardTheme => 'ธีมกระดาน';

  @override
  String get boardThemeSlate => 'สเลท';

  @override
  String get boardThemeWood => 'ไม้';

  @override
  String get boardThemeHighContrast => 'คอนทราสต์สูง';

  @override
  String get sectionAppearance => 'รูปลักษณ์';

  @override
  String get appearanceDark => 'มืด';

  @override
  String get appearanceLight => 'สว่าง';

  @override
  String get moveSoundsTitle => 'เสียงเดิน & กินหมาก';

  @override
  String get moveSoundsSubtitle => 'เสียงเฉพาะเมื่อรุกและรุกฆาต';

  @override
  String get hapticFeedbackTitle => 'การสั่นตอบสนอง';

  @override
  String get hapticFeedbackSubtitle => 'สั่นเมื่อเดินผิดกฎและเวลาใกล้หมด';

  @override
  String get sectionAccount => 'บัญชี';

  @override
  String get profileAndUsername => 'โปรไฟล์และชื่อผู้ใช้';

  @override
  String get privacy => 'ความเป็นส่วนตัว';

  @override
  String get blockedPlayers => 'ผู้เล่นที่บล็อก';

  @override
  String get signOut => 'ออกจากระบบ';

  @override
  String get sectionLanguage => 'ภาษา';
}
