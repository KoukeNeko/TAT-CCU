import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_zh.dart';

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
    Locale('ja'),
    Locale('zh'),
  ];

  /// No description provided for @navToday.
  ///
  /// In zh, this message translates to:
  /// **'首頁'**
  String get navToday;

  /// No description provided for @navTimetable.
  ///
  /// In zh, this message translates to:
  /// **'課表'**
  String get navTimetable;

  /// No description provided for @navCourses.
  ///
  /// In zh, this message translates to:
  /// **'課程'**
  String get navCourses;

  /// No description provided for @navCalendar.
  ///
  /// In zh, this message translates to:
  /// **'日曆'**
  String get navCalendar;

  /// No description provided for @navMore.
  ///
  /// In zh, this message translates to:
  /// **'更多'**
  String get navMore;

  /// No description provided for @signInPortal.
  ///
  /// In zh, this message translates to:
  /// **'登入單一入口'**
  String get signInPortal;

  /// No description provided for @retry.
  ///
  /// In zh, this message translates to:
  /// **'重試'**
  String get retry;

  /// No description provided for @updatedAt.
  ///
  /// In zh, this message translates to:
  /// **'更新於 {time}'**
  String updatedAt(String time);

  /// No description provided for @loadFailed.
  ///
  /// In zh, this message translates to:
  /// **'無法載入'**
  String get loadFailed;

  /// No description provided for @toDo.
  ///
  /// In zh, this message translates to:
  /// **'待辦'**
  String get toDo;

  /// No description provided for @nothingDueSoon.
  ///
  /// In zh, this message translates to:
  /// **'14 天內沒有到期項目'**
  String get nothingDueSoon;

  /// No description provided for @unitHours.
  ///
  /// In zh, this message translates to:
  /// **'小時'**
  String get unitHours;

  /// No description provided for @unitDays.
  ///
  /// In zh, this message translates to:
  /// **'天'**
  String get unitDays;

  /// No description provided for @unitMinutes.
  ///
  /// In zh, this message translates to:
  /// **'分鐘'**
  String get unitMinutes;

  /// No description provided for @unitMinutesLater.
  ///
  /// In zh, this message translates to:
  /// **'分鐘後'**
  String get unitMinutesLater;

  /// No description provided for @unitHoursLater.
  ///
  /// In zh, this message translates to:
  /// **'小時後'**
  String get unitHoursLater;

  /// No description provided for @todayNoClasses.
  ///
  /// In zh, this message translates to:
  /// **'今天沒有課'**
  String get todayNoClasses;

  /// No description provided for @todayClassesOver.
  ///
  /// In zh, this message translates to:
  /// **'今天的課結束了'**
  String get todayClassesOver;

  /// No description provided for @todayClassesLeft.
  ///
  /// In zh, this message translates to:
  /// **'今天還有{count, select, 1{一} 2{兩} 3{三} 4{四} 5{五} 6{六} 7{七} 8{八} 9{九} 10{十} other{ {count} }}堂課'**
  String todayClassesLeft(String count);

  /// No description provided for @inClass.
  ///
  /// In zh, this message translates to:
  /// **'上課中'**
  String get inClass;

  /// No description provided for @untilTime.
  ///
  /// In zh, this message translates to:
  /// **'到 {time}'**
  String untilTime(String time);

  /// No description provided for @nextClass.
  ///
  /// In zh, this message translates to:
  /// **'下一堂'**
  String get nextClass;

  /// No description provided for @startsAt.
  ///
  /// In zh, this message translates to:
  /// **'{time} 開始'**
  String startsAt(String time);

  /// No description provided for @dueThisWeek.
  ///
  /// In zh, this message translates to:
  /// **'本週到期'**
  String get dueThisWeek;

  /// No description provided for @unread.
  ///
  /// In zh, this message translates to:
  /// **'未讀'**
  String get unread;

  /// No description provided for @notifications.
  ///
  /// In zh, this message translates to:
  /// **'通知'**
  String get notifications;

  /// No description provided for @notificationsUnread.
  ///
  /// In zh, this message translates to:
  /// **'通知，{count} 則未讀'**
  String notificationsUnread(int count);

  /// No description provided for @mail.
  ///
  /// In zh, this message translates to:
  /// **'信件'**
  String get mail;

  /// No description provided for @noNotifications.
  ///
  /// In zh, this message translates to:
  /// **'沒有通知'**
  String get noNotifications;

  /// No description provided for @noSubject.
  ///
  /// In zh, this message translates to:
  /// **'（無主旨）'**
  String get noSubject;

  /// No description provided for @noMail.
  ///
  /// In zh, this message translates to:
  /// **'沒有信件'**
  String get noMail;

  /// No description provided for @monthTitle.
  ///
  /// In zh, this message translates to:
  /// **'{month} 月'**
  String monthTitle(String month);

  /// No description provided for @yearMonthTitle.
  ///
  /// In zh, this message translates to:
  /// **'{year} 年 {month} 月'**
  String yearMonthTitle(int year, String month);

  /// No description provided for @goToToday.
  ///
  /// In zh, this message translates to:
  /// **'今天'**
  String get goToToday;

  /// No description provided for @itemCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 項'**
  String itemCount(int count);

  /// No description provided for @noEventsThisDay.
  ///
  /// In zh, this message translates to:
  /// **'這天沒有事件'**
  String get noEventsThisDay;

  /// No description provided for @academicSystem.
  ///
  /// In zh, this message translates to:
  /// **'學籍系統'**
  String get academicSystem;

  /// No description provided for @academicRecord.
  ///
  /// In zh, this message translates to:
  /// **'學籍資料'**
  String get academicRecord;

  /// No description provided for @studentNo.
  ///
  /// In zh, this message translates to:
  /// **'學號'**
  String get studentNo;

  /// No description provided for @englishName.
  ///
  /// In zh, this message translates to:
  /// **'英文姓名'**
  String get englishName;

  /// No description provided for @email.
  ///
  /// In zh, this message translates to:
  /// **'電子郵件'**
  String get email;

  /// No description provided for @mobile.
  ///
  /// In zh, this message translates to:
  /// **'行動電話'**
  String get mobile;

  /// No description provided for @onSchoolWebsite.
  ///
  /// In zh, this message translates to:
  /// **'在學校網站辦理'**
  String get onSchoolWebsite;

  /// No description provided for @editNameContact.
  ///
  /// In zh, this message translates to:
  /// **'修改英文姓名與聯絡資料'**
  String get editNameContact;

  /// No description provided for @studentPhoto.
  ///
  /// In zh, this message translates to:
  /// **'學生照片'**
  String get studentPhoto;

  /// No description provided for @enrollmentCertificate.
  ///
  /// In zh, this message translates to:
  /// **'在學證明書'**
  String get enrollmentCertificate;

  /// No description provided for @generating.
  ///
  /// In zh, this message translates to:
  /// **'產生中'**
  String get generating;

  /// No description provided for @generate.
  ///
  /// In zh, this message translates to:
  /// **'產生'**
  String get generate;

  /// No description provided for @regenerate.
  ///
  /// In zh, this message translates to:
  /// **'重新產生'**
  String get regenerate;

  /// No description provided for @open.
  ///
  /// In zh, this message translates to:
  /// **'開啟'**
  String get open;

  /// No description provided for @share.
  ///
  /// In zh, this message translates to:
  /// **'分享'**
  String get share;

  /// No description provided for @notYetThisSemester.
  ///
  /// In zh, this message translates to:
  /// **'本學期尚未產生'**
  String get notYetThisSemester;

  /// No description provided for @validPrinted.
  ///
  /// In zh, this message translates to:
  /// **'有效・列印日 {date}'**
  String validPrinted(String date);

  /// No description provided for @expiredPrinted.
  ///
  /// In zh, this message translates to:
  /// **'已過期・列印日 {date}'**
  String expiredPrinted(String date);

  /// No description provided for @savedToDevice.
  ///
  /// In zh, this message translates to:
  /// **'已存到裝置 {time}'**
  String savedToDevice(String time);

  /// No description provided for @notPdf.
  ///
  /// In zh, this message translates to:
  /// **'學校回傳的不是 PDF'**
  String get notPdf;

  /// No description provided for @courseSelection.
  ///
  /// In zh, this message translates to:
  /// **'選課系統'**
  String get courseSelection;

  /// No description provided for @viewInApp.
  ///
  /// In zh, this message translates to:
  /// **'在 App 查看'**
  String get viewInApp;

  /// No description provided for @courseCountShort.
  ///
  /// In zh, this message translates to:
  /// **'{count} 門'**
  String courseCountShort(int count);

  /// No description provided for @selectionQuery.
  ///
  /// In zh, this message translates to:
  /// **'選課查詢'**
  String get selectionQuery;

  /// No description provided for @thisSemesterCredits.
  ///
  /// In zh, this message translates to:
  /// **'本學期・{credits} 學分'**
  String thisSemesterCredits(String credits);

  /// No description provided for @typeCredits.
  ///
  /// In zh, this message translates to:
  /// **'{type} {credits} 學分'**
  String typeCredits(String type, String credits);

  /// No description provided for @courseChanges.
  ///
  /// In zh, this message translates to:
  /// **'開排課異動查詢'**
  String get courseChanges;

  /// No description provided for @schoolwideChanges.
  ///
  /// In zh, this message translates to:
  /// **'全校本學期異動'**
  String get schoolwideChanges;

  /// No description provided for @myApplications.
  ///
  /// In zh, this message translates to:
  /// **'我的申請'**
  String get myApplications;

  /// No description provided for @applicationsHint.
  ///
  /// In zh, this message translates to:
  /// **'加簽、超短修、校際、棄選、學程'**
  String get applicationsHint;

  /// No description provided for @kindCount.
  ///
  /// In zh, this message translates to:
  /// **'{kind} {count} 筆'**
  String kindCount(String kind, int count);

  /// No description provided for @programs.
  ///
  /// In zh, this message translates to:
  /// **'跨領域學程'**
  String get programs;

  /// No description provided for @programsDetail.
  ///
  /// In zh, this message translates to:
  /// **'學程與開設單位'**
  String get programsDetail;

  /// No description provided for @notOpen.
  ///
  /// In zh, this message translates to:
  /// **'未開放'**
  String get notOpen;

  /// No description provided for @noData.
  ///
  /// In zh, this message translates to:
  /// **'沒有資料'**
  String get noData;

  /// No description provided for @grades.
  ///
  /// In zh, this message translates to:
  /// **'成績'**
  String get grades;

  /// No description provided for @gradesThisTerm.
  ///
  /// In zh, this message translates to:
  /// **'本學期'**
  String get gradesThisTerm;

  /// No description provided for @gradesHistory.
  ///
  /// In zh, this message translates to:
  /// **'歷年'**
  String get gradesHistory;

  /// No description provided for @gradesOnSchoolSite.
  ///
  /// In zh, this message translates to:
  /// **'在學校網站查看'**
  String get gradesOnSchoolSite;

  /// No description provided for @courseCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 門課'**
  String courseCount(int count);

  /// No description provided for @account.
  ///
  /// In zh, this message translates to:
  /// **'帳號'**
  String get account;

  /// No description provided for @ecourseSignedIn.
  ///
  /// In zh, this message translates to:
  /// **'eCourse2 已登入'**
  String get ecourseSignedIn;

  /// No description provided for @ecourseSignedOut.
  ///
  /// In zh, this message translates to:
  /// **'eCourse2 未登入'**
  String get ecourseSignedOut;

  /// No description provided for @searchSystems.
  ///
  /// In zh, this message translates to:
  /// **'搜尋系統'**
  String get searchSystems;

  /// No description provided for @replaceWith.
  ///
  /// In zh, this message translates to:
  /// **'換成'**
  String get replaceWith;

  /// No description provided for @settings.
  ///
  /// In zh, this message translates to:
  /// **'設定'**
  String get settings;

  /// No description provided for @appearance.
  ///
  /// In zh, this message translates to:
  /// **'外觀'**
  String get appearance;

  /// No description provided for @language.
  ///
  /// In zh, this message translates to:
  /// **'語言'**
  String get language;

  /// No description provided for @followSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟隨系統'**
  String get followSystem;

  /// No description provided for @themeLight.
  ///
  /// In zh, this message translates to:
  /// **'淺色'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In zh, this message translates to:
  /// **'深色'**
  String get themeDark;

  /// No description provided for @noGrades.
  ///
  /// In zh, this message translates to:
  /// **'還沒有成績'**
  String get noGrades;

  /// No description provided for @itemNotFound.
  ///
  /// In zh, this message translates to:
  /// **'找不到這個項目'**
  String get itemNotFound;

  /// No description provided for @stepOpens.
  ///
  /// In zh, this message translates to:
  /// **'開放'**
  String get stepOpens;

  /// No description provided for @stepSubmitted.
  ///
  /// In zh, this message translates to:
  /// **'繳交'**
  String get stepSubmitted;

  /// No description provided for @notSubmitted.
  ///
  /// In zh, this message translates to:
  /// **'未繳交'**
  String get notSubmitted;

  /// No description provided for @stepDue.
  ///
  /// In zh, this message translates to:
  /// **'截止'**
  String get stepDue;

  /// No description provided for @stepGrade.
  ///
  /// In zh, this message translates to:
  /// **'成績'**
  String get stepGrade;

  /// No description provided for @mySubmission.
  ///
  /// In zh, this message translates to:
  /// **'我的繳交'**
  String get mySubmission;

  /// No description provided for @description.
  ///
  /// In zh, this message translates to:
  /// **'說明'**
  String get description;

  /// No description provided for @attachments.
  ///
  /// In zh, this message translates to:
  /// **'附件'**
  String get attachments;

  /// No description provided for @stepAttempted.
  ///
  /// In zh, this message translates to:
  /// **'作答'**
  String get stepAttempted;

  /// No description provided for @notAttempted.
  ///
  /// In zh, this message translates to:
  /// **'未作答'**
  String get notAttempted;

  /// No description provided for @stepCloses.
  ///
  /// In zh, this message translates to:
  /// **'關閉'**
  String get stepCloses;

  /// No description provided for @quizSettings.
  ///
  /// In zh, this message translates to:
  /// **'設定'**
  String get quizSettings;

  /// No description provided for @quizStart.
  ///
  /// In zh, this message translates to:
  /// **'開始'**
  String get quizStart;

  /// No description provided for @quizEnd.
  ///
  /// In zh, this message translates to:
  /// **'結束'**
  String get quizEnd;

  /// No description provided for @attemptsAllowed.
  ///
  /// In zh, this message translates to:
  /// **'允許作答'**
  String get attemptsAllowed;

  /// No description provided for @unlimited.
  ///
  /// In zh, this message translates to:
  /// **'不限次數'**
  String get unlimited;

  /// No description provided for @attemptCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 次'**
  String attemptCount(int count);

  /// No description provided for @passGrade.
  ///
  /// In zh, this message translates to:
  /// **'及格分數'**
  String get passGrade;

  /// No description provided for @fullMarks.
  ///
  /// In zh, this message translates to:
  /// **'滿分 {max}'**
  String fullMarks(String max);

  /// No description provided for @noFiles.
  ///
  /// In zh, this message translates to:
  /// **'沒有檔案'**
  String get noFiles;

  /// No description provided for @filesLabel.
  ///
  /// In zh, this message translates to:
  /// **'個檔案'**
  String get filesLabel;

  /// No description provided for @total.
  ///
  /// In zh, this message translates to:
  /// **'合計'**
  String get total;

  /// No description provided for @lastUpdated.
  ///
  /// In zh, this message translates to:
  /// **'最後更新'**
  String get lastUpdated;

  /// No description provided for @fileUpdated.
  ///
  /// In zh, this message translates to:
  /// **'{size}・{date} 更新'**
  String fileUpdated(String size, String date);

  /// No description provided for @courseNotFound.
  ///
  /// In zh, this message translates to:
  /// **'找不到這門課'**
  String get courseNotFound;

  /// No description provided for @nothingDue.
  ///
  /// In zh, this message translates to:
  /// **'沒有待辦'**
  String get nothingDue;

  /// No description provided for @nameDue.
  ///
  /// In zh, this message translates to:
  /// **'{name} 到期'**
  String nameDue(String name);

  /// No description provided for @announcementsUnit.
  ///
  /// In zh, this message translates to:
  /// **'則公告'**
  String get announcementsUnit;

  /// No description provided for @currentGrade.
  ///
  /// In zh, this message translates to:
  /// **'目前成績'**
  String get currentGrade;

  /// No description provided for @courseSection.
  ///
  /// In zh, this message translates to:
  /// **'課程'**
  String get courseSection;

  /// No description provided for @allSections.
  ///
  /// In zh, this message translates to:
  /// **'全部章節'**
  String get allSections;

  /// No description provided for @sectionCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 個章節'**
  String sectionCount(int count);

  /// No description provided for @announcements.
  ///
  /// In zh, this message translates to:
  /// **'公告'**
  String get announcements;

  /// No description provided for @postCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 則'**
  String postCount(int count);

  /// No description provided for @hoursLeft.
  ///
  /// In zh, this message translates to:
  /// **'{count} 小時'**
  String hoursLeft(int count);

  /// No description provided for @daysLeft.
  ///
  /// In zh, this message translates to:
  /// **'{count} 天'**
  String daysLeft(int count);

  /// No description provided for @today.
  ///
  /// In zh, this message translates to:
  /// **'今天'**
  String get today;

  /// No description provided for @tomorrow.
  ///
  /// In zh, this message translates to:
  /// **'明天'**
  String get tomorrow;

  /// No description provided for @nextClassAt.
  ///
  /// In zh, this message translates to:
  /// **'下次上課　{when}'**
  String nextClassAt(String when);

  /// No description provided for @noContents.
  ///
  /// In zh, this message translates to:
  /// **'還沒有課程內容'**
  String get noContents;

  /// No description provided for @dueOn.
  ///
  /// In zh, this message translates to:
  /// **'{date} 截止'**
  String dueOn(String date);

  /// No description provided for @fileCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 個檔案'**
  String fileCount(int count);

  /// No description provided for @noAnnouncements.
  ///
  /// In zh, this message translates to:
  /// **'沒有公告'**
  String get noAnnouncements;

  /// No description provided for @noDiscussions.
  ///
  /// In zh, this message translates to:
  /// **'沒有討論'**
  String get noDiscussions;

  /// No description provided for @replyCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 則回覆'**
  String replyCount(int count);

  /// No description provided for @noGradeItems.
  ///
  /// In zh, this message translates to:
  /// **'還沒有成績項目'**
  String get noGradeItems;

  /// No description provided for @searchCourses.
  ///
  /// In zh, this message translates to:
  /// **'搜尋課程'**
  String get searchCourses;

  /// No description provided for @noMatchingCourses.
  ///
  /// In zh, this message translates to:
  /// **'沒有符合的課程'**
  String get noMatchingCourses;

  /// No description provided for @verifiedAt.
  ///
  /// In zh, this message translates to:
  /// **'{time} 驗證'**
  String verifiedAt(String time);

  /// No description provided for @signedOut.
  ///
  /// In zh, this message translates to:
  /// **'未登入'**
  String get signedOut;

  /// No description provided for @verifyFailed.
  ///
  /// In zh, this message translates to:
  /// **'驗證失敗'**
  String get verifyFailed;

  /// No description provided for @signedInAs.
  ///
  /// In zh, this message translates to:
  /// **'已登入：{name}'**
  String signedInAs(String name);

  /// No description provided for @signedInUnverified.
  ///
  /// In zh, this message translates to:
  /// **'已登入，未驗證'**
  String get signedInUnverified;

  /// No description provided for @verify.
  ///
  /// In zh, this message translates to:
  /// **'驗證'**
  String get verify;

  /// No description provided for @signOut.
  ///
  /// In zh, this message translates to:
  /// **'登出'**
  String get signOut;

  /// No description provided for @portalCas.
  ///
  /// In zh, this message translates to:
  /// **'單一入口（CAS）'**
  String get portalCas;

  /// No description provided for @sharedWithEcourse.
  ///
  /// In zh, this message translates to:
  /// **'與 eCourse2 共用登入'**
  String get sharedWithEcourse;

  /// No description provided for @portal.
  ///
  /// In zh, this message translates to:
  /// **'單一入口'**
  String get portal;

  /// No description provided for @openPortal.
  ///
  /// In zh, this message translates to:
  /// **'開啟單一入口'**
  String get openPortal;

  /// No description provided for @signInFailed.
  ///
  /// In zh, this message translates to:
  /// **'登入失敗：{error}'**
  String signInFailed(String error);

  /// No description provided for @signInWithPortal.
  ///
  /// In zh, this message translates to:
  /// **'以單一入口登入'**
  String get signInWithPortal;

  /// No description provided for @noClassesThisDay.
  ///
  /// In zh, this message translates to:
  /// **'這天沒有課'**
  String get noClassesThisDay;

  /// No description provided for @unscheduled.
  ///
  /// In zh, this message translates to:
  /// **'未排時間'**
  String get unscheduled;

  /// No description provided for @close.
  ///
  /// In zh, this message translates to:
  /// **'關閉'**
  String get close;

  /// No description provided for @switchSemester.
  ///
  /// In zh, this message translates to:
  /// **'切換學期'**
  String get switchSemester;

  /// No description provided for @semesterLabel.
  ///
  /// In zh, this message translates to:
  /// **'{year} 學年{term, select, 1{上學期} 2{下學期} other{暑期}}'**
  String semesterLabel(String year, String term);

  /// No description provided for @sectionGeneral.
  ///
  /// In zh, this message translates to:
  /// **'一般'**
  String get sectionGeneral;

  /// No description provided for @eventLabel.
  ///
  /// In zh, this message translates to:
  /// **'{kind, select, assign{作業} quiz{測驗} course{課程事件} user{個人事件} site{全校事件} other{活動}}{action, select, due{到期} close{關閉} open{開放} other{}}'**
  String eventLabel(String kind, String action);

  /// No description provided for @timetableDay.
  ///
  /// In zh, this message translates to:
  /// **'日'**
  String get timetableDay;

  /// No description provided for @timetableWeek.
  ///
  /// In zh, this message translates to:
  /// **'週'**
  String get timetableWeek;

  /// No description provided for @weekdayShort.
  ///
  /// In zh, this message translates to:
  /// **'{day, select, 1{一} 2{二} 3{三} 4{四} 5{五} 6{六} 7{日} other{}}'**
  String weekdayShort(String day);

  /// No description provided for @weekdayFull.
  ///
  /// In zh, this message translates to:
  /// **'{day, select, 1{週一} 2{週二} 3{週三} 4{週四} 5{週五} 6{週六} 7{週日} other{}}'**
  String weekdayFull(String day);

  /// No description provided for @leave.
  ///
  /// In zh, this message translates to:
  /// **'請假'**
  String get leave;

  /// No description provided for @leaveApproved.
  ///
  /// In zh, this message translates to:
  /// **'已核准'**
  String get leaveApproved;

  /// No description provided for @leavePending.
  ///
  /// In zh, this message translates to:
  /// **'審核中'**
  String get leavePending;

  /// No description provided for @leaveCancelled.
  ///
  /// In zh, this message translates to:
  /// **'已銷假'**
  String get leaveCancelled;

  /// No description provided for @myLeaves.
  ///
  /// In zh, this message translates to:
  /// **'假單'**
  String get myLeaves;

  /// No description provided for @noLeaves.
  ///
  /// In zh, this message translates to:
  /// **'沒有假單'**
  String get noLeaves;

  /// No description provided for @applyLeave.
  ///
  /// In zh, this message translates to:
  /// **'請假申請'**
  String get applyLeave;

  /// No description provided for @cancelLeave.
  ///
  /// In zh, this message translates to:
  /// **'銷假申請'**
  String get cancelLeave;

  /// No description provided for @recordCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 筆'**
  String recordCount(int count);

  /// No description provided for @library.
  ///
  /// In zh, this message translates to:
  /// **'我的圖書館'**
  String get library;

  /// No description provided for @loansOverdue.
  ///
  /// In zh, this message translates to:
  /// **'逾期'**
  String get loansOverdue;

  /// No description provided for @loansNextDue.
  ///
  /// In zh, this message translates to:
  /// **'最近到期'**
  String get loansNextDue;

  /// No description provided for @onLoan.
  ///
  /// In zh, this message translates to:
  /// **'借閱中'**
  String get onLoan;

  /// No description provided for @noLoans.
  ///
  /// In zh, this message translates to:
  /// **'沒有借閱中的書'**
  String get noLoans;

  /// No description provided for @bookCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 本'**
  String bookCount(int count);

  /// No description provided for @dueToday.
  ///
  /// In zh, this message translates to:
  /// **'今天到期'**
  String get dueToday;

  /// No description provided for @daysOverdue.
  ///
  /// In zh, this message translates to:
  /// **'逾期 {count} 天'**
  String daysOverdue(int count);

  /// No description provided for @holdsReady.
  ///
  /// In zh, this message translates to:
  /// **'{count} 本預約書可取'**
  String holdsReady(int count);

  /// No description provided for @heldUntil.
  ///
  /// In zh, this message translates to:
  /// **'保留至 {date}'**
  String heldUntil(String date);

  /// No description provided for @loansAndRenewals.
  ///
  /// In zh, this message translates to:
  /// **'借閱與續借'**
  String get loansAndRenewals;

  /// No description provided for @loanDue.
  ///
  /// In zh, this message translates to:
  /// **'{date} 到期'**
  String loanDue(String date);

  /// No description provided for @loanDaysLeft.
  ///
  /// In zh, this message translates to:
  /// **'剩 {count} 天'**
  String loanDaysLeft(int count);

  /// No description provided for @rememberPasswordTitle.
  ///
  /// In zh, this message translates to:
  /// **'記住密碼？'**
  String get rememberPasswordTitle;

  /// No description provided for @rememberPasswordBody.
  ///
  /// In zh, this message translates to:
  /// **'下次需要登入單一入口時自動填入並送出。密碼加密存在這台裝置上。'**
  String get rememberPasswordBody;

  /// No description provided for @notNow.
  ///
  /// In zh, this message translates to:
  /// **'不要'**
  String get notNow;

  /// No description provided for @remember.
  ///
  /// In zh, this message translates to:
  /// **'記住'**
  String get remember;

  /// No description provided for @autoSignIn.
  ///
  /// In zh, this message translates to:
  /// **'自動登入'**
  String get autoSignIn;

  /// No description provided for @deleteSavedPassword.
  ///
  /// In zh, this message translates to:
  /// **'刪除儲存的密碼'**
  String get deleteSavedPassword;

  /// No description provided for @campusConnecting.
  ///
  /// In zh, this message translates to:
  /// **'連線中'**
  String get campusConnecting;

  /// No description provided for @campusFillingIn.
  ///
  /// In zh, this message translates to:
  /// **'自動填入帳號密碼'**
  String get campusFillingIn;

  /// No description provided for @campusVerifying.
  ///
  /// In zh, this message translates to:
  /// **'Cloudflare 驗證'**
  String get campusVerifying;

  /// No description provided for @campusReading.
  ///
  /// In zh, this message translates to:
  /// **'讀取資料'**
  String get campusReading;

  /// No description provided for @showPage.
  ///
  /// In zh, this message translates to:
  /// **'顯示網頁'**
  String get showPage;

  /// No description provided for @librarySearchHint.
  ///
  /// In zh, this message translates to:
  /// **'搜尋館藏、期刊、資料庫'**
  String get librarySearchHint;

  /// No description provided for @kindCatalog.
  ///
  /// In zh, this message translates to:
  /// **'館藏'**
  String get kindCatalog;

  /// No description provided for @kindJournal.
  ///
  /// In zh, this message translates to:
  /// **'期刊'**
  String get kindJournal;

  /// No description provided for @kindDatabase.
  ///
  /// In zh, this message translates to:
  /// **'資料庫'**
  String get kindDatabase;

  /// No description provided for @onShelf.
  ///
  /// In zh, this message translates to:
  /// **'在架'**
  String get onShelf;

  /// No description provided for @checkedOut.
  ///
  /// In zh, this message translates to:
  /// **'借出'**
  String get checkedOut;

  /// No description provided for @online.
  ///
  /// In zh, this message translates to:
  /// **'線上全文'**
  String get online;

  /// No description provided for @typeBooks.
  ///
  /// In zh, this message translates to:
  /// **'圖書'**
  String get typeBooks;

  /// No description provided for @typeDissertations.
  ///
  /// In zh, this message translates to:
  /// **'學位論文'**
  String get typeDissertations;

  /// No description provided for @typeVideos.
  ///
  /// In zh, this message translates to:
  /// **'影音'**
  String get typeVideos;

  /// No description provided for @sortRelevance.
  ///
  /// In zh, this message translates to:
  /// **'相關性'**
  String get sortRelevance;

  /// No description provided for @sortNewest.
  ///
  /// In zh, this message translates to:
  /// **'新到舊'**
  String get sortNewest;

  /// No description provided for @sortTitle.
  ///
  /// In zh, this message translates to:
  /// **'題名'**
  String get sortTitle;

  /// No description provided for @anyTime.
  ///
  /// In zh, this message translates to:
  /// **'不限'**
  String get anyTime;

  /// No description provided for @lastYears.
  ///
  /// In zh, this message translates to:
  /// **'近 {count} 年'**
  String lastYears(int count);

  /// No description provided for @filter.
  ///
  /// In zh, this message translates to:
  /// **'篩選'**
  String get filter;

  /// No description provided for @filterAvailability.
  ///
  /// In zh, this message translates to:
  /// **'取得方式'**
  String get filterAvailability;

  /// No description provided for @filterType.
  ///
  /// In zh, this message translates to:
  /// **'資源類型'**
  String get filterType;

  /// No description provided for @filterSort.
  ///
  /// In zh, this message translates to:
  /// **'排序'**
  String get filterSort;

  /// No description provided for @filterYear.
  ///
  /// In zh, this message translates to:
  /// **'出版年'**
  String get filterYear;

  /// No description provided for @showResults.
  ///
  /// In zh, this message translates to:
  /// **'顯示結果'**
  String get showResults;

  /// No description provided for @resultCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 筆'**
  String resultCount(int count);

  /// No description provided for @holdings.
  ///
  /// In zh, this message translates to:
  /// **'館藏'**
  String get holdings;

  /// No description provided for @requestHold.
  ///
  /// In zh, this message translates to:
  /// **'預約'**
  String get requestHold;

  /// No description provided for @readOnline.
  ///
  /// In zh, this message translates to:
  /// **'線上閱讀'**
  String get readOnline;

  /// No description provided for @cite.
  ///
  /// In zh, this message translates to:
  /// **'引用'**
  String get cite;

  /// No description provided for @citationCopied.
  ///
  /// In zh, this message translates to:
  /// **'已複製引用'**
  String get citationCopied;

  /// No description provided for @bibDetails.
  ///
  /// In zh, this message translates to:
  /// **'詳細書目'**
  String get bibDetails;

  /// No description provided for @publisher.
  ///
  /// In zh, this message translates to:
  /// **'出版者'**
  String get publisher;

  /// No description provided for @subjects.
  ///
  /// In zh, this message translates to:
  /// **'主題'**
  String get subjects;

  /// No description provided for @collections.
  ///
  /// In zh, this message translates to:
  /// **'主題館藏'**
  String get collections;

  /// No description provided for @newBooks.
  ///
  /// In zh, this message translates to:
  /// **'新進圖書'**
  String get newBooks;

  /// No description provided for @noBooks.
  ///
  /// In zh, this message translates to:
  /// **'沒有書目'**
  String get noBooks;

  /// No description provided for @renewAll.
  ///
  /// In zh, this message translates to:
  /// **'全部續借'**
  String get renewAll;

  /// No description provided for @renew.
  ///
  /// In zh, this message translates to:
  /// **'續借'**
  String get renew;

  /// No description provided for @notRenewable.
  ///
  /// In zh, this message translates to:
  /// **'不可續借'**
  String get notRenewable;

  /// No description provided for @dueDate.
  ///
  /// In zh, this message translates to:
  /// **'到期'**
  String get dueDate;

  /// No description provided for @renewPending.
  ///
  /// In zh, this message translates to:
  /// **'續借申請已送出'**
  String get renewPending;

  /// No description provided for @renewFailed.
  ///
  /// In zh, this message translates to:
  /// **'無法續借'**
  String get renewFailed;

  /// No description provided for @renewedCount.
  ///
  /// In zh, this message translates to:
  /// **'已續借 {renewed} / {total} 本'**
  String renewedCount(int renewed, int total);

  /// No description provided for @cancelHoldFailed.
  ///
  /// In zh, this message translates to:
  /// **'無法取消預約'**
  String get cancelHoldFailed;

  /// No description provided for @holds.
  ///
  /// In zh, this message translates to:
  /// **'預約'**
  String get holds;

  /// No description provided for @holdReady.
  ///
  /// In zh, this message translates to:
  /// **'可取'**
  String get holdReady;

  /// No description provided for @holdWaiting.
  ///
  /// In zh, this message translates to:
  /// **'等待中'**
  String get holdWaiting;

  /// No description provided for @cancelHoldTitle.
  ///
  /// In zh, this message translates to:
  /// **'取消預約？'**
  String get cancelHoldTitle;

  /// No description provided for @cancelHold.
  ///
  /// In zh, this message translates to:
  /// **'取消預約'**
  String get cancelHold;

  /// No description provided for @keepHold.
  ///
  /// In zh, this message translates to:
  /// **'保留'**
  String get keepHold;

  /// No description provided for @libraryDiscovery.
  ///
  /// In zh, this message translates to:
  /// **'圖書館資源探索'**
  String get libraryDiscovery;

  /// No description provided for @viewAll.
  ///
  /// In zh, this message translates to:
  /// **'全部'**
  String get viewAll;

  /// No description provided for @otherCollections.
  ///
  /// In zh, this message translates to:
  /// **'其他主題館藏'**
  String get otherCollections;

  /// No description provided for @allCollections.
  ///
  /// In zh, this message translates to:
  /// **'全部 {count} 個'**
  String allCollections(int count);

  /// No description provided for @studySpace.
  ///
  /// In zh, this message translates to:
  /// **'自學空間'**
  String get studySpace;

  /// No description provided for @scanToCheckIn.
  ///
  /// In zh, this message translates to:
  /// **'掃描報到・開門'**
  String get scanToCheckIn;

  /// No description provided for @openHours.
  ///
  /// In zh, this message translates to:
  /// **'開放'**
  String get openHours;

  /// No description provided for @validFor.
  ///
  /// In zh, this message translates to:
  /// **'有效'**
  String get validFor;

  /// No description provided for @refreshing.
  ///
  /// In zh, this message translates to:
  /// **'更新中'**
  String get refreshing;

  /// No description provided for @refresh.
  ///
  /// In zh, this message translates to:
  /// **'重新整理'**
  String get refresh;

  /// No description provided for @available.
  ///
  /// In zh, this message translates to:
  /// **'可前往'**
  String get available;

  /// No description provided for @bookSpace.
  ///
  /// In zh, this message translates to:
  /// **'預約'**
  String get bookSpace;

  /// No description provided for @updatesIn.
  ///
  /// In zh, this message translates to:
  /// **'{count} 秒後更新'**
  String updatesIn(int count);

  /// No description provided for @designLanguage.
  ///
  /// In zh, this message translates to:
  /// **'設計語言'**
  String get designLanguage;

  /// No description provided for @dlColors.
  ///
  /// In zh, this message translates to:
  /// **'色彩'**
  String get dlColors;

  /// No description provided for @dlCorners.
  ///
  /// In zh, this message translates to:
  /// **'圓角'**
  String get dlCorners;

  /// No description provided for @dlSpacing.
  ///
  /// In zh, this message translates to:
  /// **'間距'**
  String get dlSpacing;

  /// No description provided for @dlType.
  ///
  /// In zh, this message translates to:
  /// **'字體'**
  String get dlType;

  /// No description provided for @dlComponents.
  ///
  /// In zh, this message translates to:
  /// **'元件'**
  String get dlComponents;

  /// No description provided for @dlFunctional.
  ///
  /// In zh, this message translates to:
  /// **'功能色'**
  String get dlFunctional;

  /// No description provided for @dlIdentity.
  ///
  /// In zh, this message translates to:
  /// **'識別色'**
  String get dlIdentity;

  /// No description provided for @dlRoleNow.
  ///
  /// In zh, this message translates to:
  /// **'目前・選取'**
  String get dlRoleNow;

  /// No description provided for @dlRoleNext.
  ///
  /// In zh, this message translates to:
  /// **'下一個・行程'**
  String get dlRoleNext;

  /// No description provided for @dlRoleDue.
  ///
  /// In zh, this message translates to:
  /// **'到期・注意'**
  String get dlRoleDue;

  /// No description provided for @dlRoleUnread.
  ///
  /// In zh, this message translates to:
  /// **'未讀'**
  String get dlRoleUnread;

  /// No description provided for @aboutApp.
  ///
  /// In zh, this message translates to:
  /// **'App'**
  String get aboutApp;

  /// No description provided for @loadingCollections.
  ///
  /// In zh, this message translates to:
  /// **'讀取館藏清單'**
  String get loadingCollections;

  /// No description provided for @loadingShelves.
  ///
  /// In zh, this message translates to:
  /// **'讀取新書與暢銷榜'**
  String get loadingShelves;

  /// No description provided for @events.
  ///
  /// In zh, this message translates to:
  /// **'活動報名'**
  String get events;

  /// No description provided for @searchEvents.
  ///
  /// In zh, this message translates to:
  /// **'搜尋活動'**
  String get searchEvents;

  /// No description provided for @within3Days.
  ///
  /// In zh, this message translates to:
  /// **'3 日內'**
  String get within3Days;

  /// No description provided for @withinWeek.
  ///
  /// In zh, this message translates to:
  /// **'一週內'**
  String get withinWeek;

  /// No description provided for @withinMonth.
  ///
  /// In zh, this message translates to:
  /// **'一個月內'**
  String get withinMonth;

  /// No description provided for @allTime.
  ///
  /// In zh, this message translates to:
  /// **'全部時間'**
  String get allTime;

  /// No description provided for @eventsOpen.
  ///
  /// In zh, this message translates to:
  /// **'接受報名中'**
  String get eventsOpen;

  /// No description provided for @eventsOngoing.
  ///
  /// In zh, this message translates to:
  /// **'活動進行中'**
  String get eventsOngoing;

  /// No description provided for @eventsClosed.
  ///
  /// In zh, this message translates to:
  /// **'已截止報名'**
  String get eventsClosed;

  /// No description provided for @anyStatus.
  ///
  /// In zh, this message translates to:
  /// **'全部狀態'**
  String get anyStatus;

  /// No description provided for @eventCategory.
  ///
  /// In zh, this message translates to:
  /// **'類別'**
  String get eventCategory;

  /// No description provided for @anyCategory.
  ///
  /// In zh, this message translates to:
  /// **'全部類別'**
  String get anyCategory;

  /// No description provided for @myEvents.
  ///
  /// In zh, this message translates to:
  /// **'我的活動'**
  String get myEvents;

  /// No description provided for @nextSignedUp.
  ///
  /// In zh, this message translates to:
  /// **'下一場・已報名'**
  String get nextSignedUp;

  /// No description provided for @inDays.
  ///
  /// In zh, this message translates to:
  /// **'{count} 天後'**
  String inDays(int count);

  /// No description provided for @waitlistSpots.
  ///
  /// In zh, this message translates to:
  /// **'備取 {taken}/{total}'**
  String waitlistSpots(int taken, int total);

  /// No description provided for @waitlistOnly.
  ///
  /// In zh, this message translates to:
  /// **'正取已滿・備取 {taken} / {total}'**
  String waitlistOnly(int taken, int total);

  /// No description provided for @externalSignUp.
  ///
  /// In zh, this message translates to:
  /// **'外部報名'**
  String get externalSignUp;

  /// No description provided for @signUpClosed.
  ///
  /// In zh, this message translates to:
  /// **'已截止'**
  String get signUpClosed;

  /// No description provided for @signedUp.
  ///
  /// In zh, this message translates to:
  /// **'已報名'**
  String get signedUp;

  /// No description provided for @eventFull.
  ///
  /// In zh, this message translates to:
  /// **'額滿'**
  String get eventFull;

  /// No description provided for @eventDate.
  ///
  /// In zh, this message translates to:
  /// **'日期'**
  String get eventDate;

  /// No description provided for @eventPlace.
  ///
  /// In zh, this message translates to:
  /// **'地點'**
  String get eventPlace;

  /// No description provided for @eventOrganizer.
  ///
  /// In zh, this message translates to:
  /// **'承辦'**
  String get eventOrganizer;

  /// No description provided for @eventContact.
  ///
  /// In zh, this message translates to:
  /// **'聯絡'**
  String get eventContact;

  /// No description provided for @eventIntro.
  ///
  /// In zh, this message translates to:
  /// **'活動介紹'**
  String get eventIntro;

  /// No description provided for @signUp.
  ///
  /// In zh, this message translates to:
  /// **'報名'**
  String get signUp;

  /// No description provided for @signUpWaitlist.
  ///
  /// In zh, this message translates to:
  /// **'報名備取'**
  String get signUpWaitlist;

  /// No description provided for @goSignUp.
  ///
  /// In zh, this message translates to:
  /// **'前往報名'**
  String get goSignUp;

  /// No description provided for @cancelSignUp.
  ///
  /// In zh, this message translates to:
  /// **'取消報名'**
  String get cancelSignUp;

  /// No description provided for @cancelSignUpTitle.
  ///
  /// In zh, this message translates to:
  /// **'取消報名？'**
  String get cancelSignUpTitle;

  /// No description provided for @keepSignUp.
  ///
  /// In zh, this message translates to:
  /// **'保留'**
  String get keepSignUp;

  /// No description provided for @signUpName.
  ///
  /// In zh, this message translates to:
  /// **'報名者姓名'**
  String get signUpName;

  /// No description provided for @signUpEmail.
  ///
  /// In zh, this message translates to:
  /// **'報名信箱'**
  String get signUpEmail;

  /// No description provided for @submit.
  ///
  /// In zh, this message translates to:
  /// **'送出'**
  String get submit;

  /// No description provided for @noMatchingEvents.
  ///
  /// In zh, this message translates to:
  /// **'沒有符合的活動'**
  String get noMatchingEvents;

  /// No description provided for @searchAnyTimeStatus.
  ///
  /// In zh, this message translates to:
  /// **'搜尋全部時間與狀態'**
  String get searchAnyTimeStatus;

  /// No description provided for @eventsAttended.
  ///
  /// In zh, this message translates to:
  /// **'已參加・{hours} 小時'**
  String eventsAttended(String hours);

  /// No description provided for @pastEvents.
  ///
  /// In zh, this message translates to:
  /// **'歷史活動'**
  String get pastEvents;

  /// No description provided for @noEventRecords.
  ///
  /// In zh, this message translates to:
  /// **'沒有紀錄'**
  String get noEventRecords;

  /// No description provided for @signUpFailed.
  ///
  /// In zh, this message translates to:
  /// **'無法報名'**
  String get signUpFailed;

  /// No description provided for @cancelSignUpFailed.
  ///
  /// In zh, this message translates to:
  /// **'無法取消報名'**
  String get cancelSignUpFailed;

  /// No description provided for @ptTitle.
  ///
  /// In zh, this message translates to:
  /// **'學習暨勞僱時數'**
  String get ptTitle;

  /// No description provided for @ptSelect.
  ///
  /// In zh, this message translates to:
  /// **'選取'**
  String get ptSelect;

  /// No description provided for @ptDone.
  ///
  /// In zh, this message translates to:
  /// **'完成'**
  String get ptDone;

  /// No description provided for @ptMonth.
  ///
  /// In zh, this message translates to:
  /// **'{year} 年 {month} 月'**
  String ptMonth(int year, int month);

  /// No description provided for @ptAllUnits.
  ///
  /// In zh, this message translates to:
  /// **'所有單位'**
  String get ptAllUnits;

  /// No description provided for @ptUnconfirmed.
  ///
  /// In zh, this message translates to:
  /// **'未確認'**
  String get ptUnconfirmed;

  /// No description provided for @ptConfirmed.
  ///
  /// In zh, this message translates to:
  /// **'已確認'**
  String get ptConfirmed;

  /// No description provided for @ptPaid.
  ///
  /// In zh, this message translates to:
  /// **'已報帳'**
  String get ptPaid;

  /// No description provided for @ptHours.
  ///
  /// In zh, this message translates to:
  /// **'{hours} 小時'**
  String ptHours(String hours);

  /// No description provided for @ptWeek.
  ///
  /// In zh, this message translates to:
  /// **'本週 {used} / {limit} 小時'**
  String ptWeek(String used, int limit);

  /// No description provided for @ptOther.
  ///
  /// In zh, this message translates to:
  /// **'其他'**
  String get ptOther;

  /// No description provided for @ptPayroll.
  ///
  /// In zh, this message translates to:
  /// **'付款清冊'**
  String get ptPayroll;

  /// No description provided for @ptPrint.
  ///
  /// In zh, this message translates to:
  /// **'列印簽到退表與批號'**
  String get ptPrint;

  /// No description provided for @ptAdd.
  ///
  /// In zh, this message translates to:
  /// **'新增時數'**
  String get ptAdd;

  /// No description provided for @ptDate.
  ///
  /// In zh, this message translates to:
  /// **'日期'**
  String get ptDate;

  /// No description provided for @ptUnit.
  ///
  /// In zh, this message translates to:
  /// **'單位'**
  String get ptUnit;

  /// No description provided for @ptTime.
  ///
  /// In zh, this message translates to:
  /// **'時間'**
  String get ptTime;

  /// No description provided for @ptWork.
  ///
  /// In zh, this message translates to:
  /// **'內容'**
  String get ptWork;

  /// No description provided for @ptStage.
  ///
  /// In zh, this message translates to:
  /// **'加入待儲存'**
  String get ptStage;

  /// No description provided for @ptStaged.
  ///
  /// In zh, this message translates to:
  /// **'待儲存 {count} 筆・{hours} 小時'**
  String ptStaged(int count, String hours);

  /// No description provided for @ptSaveCount.
  ///
  /// In zh, this message translates to:
  /// **'儲存 {count} 筆'**
  String ptSaveCount(int count);

  /// No description provided for @ptSaveTitle.
  ///
  /// In zh, this message translates to:
  /// **'儲存 {count} 筆時數？'**
  String ptSaveTitle(int count);

  /// No description provided for @ptSave.
  ///
  /// In zh, this message translates to:
  /// **'儲存'**
  String get ptSave;

  /// No description provided for @ptEndAfterStart.
  ///
  /// In zh, this message translates to:
  /// **'結束時間要晚於開始時間'**
  String get ptEndAfterStart;

  /// No description provided for @ptOverlap.
  ///
  /// In zh, this message translates to:
  /// **'與 {slot} 重疊'**
  String ptOverlap(String slot);

  /// No description provided for @ptWeekOver.
  ///
  /// In zh, this message translates to:
  /// **'本週會到 {total} 小時，超過每週 {limit} 小時'**
  String ptWeekOver(String total, int limit);

  /// No description provided for @ptDeleteCount.
  ///
  /// In zh, this message translates to:
  /// **'刪除 {count} 筆'**
  String ptDeleteCount(int count);

  /// No description provided for @ptDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'刪除 {count} 筆時數？'**
  String ptDeleteTitle(int count);

  /// No description provided for @ptDelete.
  ///
  /// In zh, this message translates to:
  /// **'刪除'**
  String get ptDelete;

  /// No description provided for @ptSelected.
  ///
  /// In zh, this message translates to:
  /// **'已選 {count} 筆'**
  String ptSelected(int count);

  /// No description provided for @ptNoRecords.
  ///
  /// In zh, this message translates to:
  /// **'沒有時數紀錄'**
  String get ptNoRecords;

  /// No description provided for @ptSearchUnits.
  ///
  /// In zh, this message translates to:
  /// **'搜尋單位'**
  String get ptSearchUnits;

  /// No description provided for @ptMyUnits.
  ///
  /// In zh, this message translates to:
  /// **'我的單位'**
  String get ptMyUnits;

  /// No description provided for @ptBatch.
  ///
  /// In zh, this message translates to:
  /// **'批號'**
  String get ptBatch;

  /// No description provided for @ptSheet.
  ///
  /// In zh, this message translates to:
  /// **'簽到退表'**
  String get ptSheet;

  /// No description provided for @ptOpenSheet.
  ///
  /// In zh, this message translates to:
  /// **'開啟簽到退表'**
  String get ptOpenSheet;

  /// No description provided for @ptNet.
  ///
  /// In zh, this message translates to:
  /// **'實領'**
  String get ptNet;

  /// No description provided for @ptGross.
  ///
  /// In zh, this message translates to:
  /// **'應支金額'**
  String get ptGross;

  /// No description provided for @ptWage.
  ///
  /// In zh, this message translates to:
  /// **'應領金額'**
  String get ptWage;

  /// No description provided for @ptEmpLabor.
  ///
  /// In zh, this message translates to:
  /// **'機關勞保'**
  String get ptEmpLabor;

  /// No description provided for @ptEmpPension.
  ///
  /// In zh, this message translates to:
  /// **'機關勞退'**
  String get ptEmpPension;

  /// No description provided for @ptEmpHealth.
  ///
  /// In zh, this message translates to:
  /// **'機關健保'**
  String get ptEmpHealth;

  /// No description provided for @ptEmpSupp.
  ///
  /// In zh, this message translates to:
  /// **'機關負擔補充保費'**
  String get ptEmpSupp;

  /// No description provided for @ptDeduct.
  ///
  /// In zh, this message translates to:
  /// **'代扣款項'**
  String get ptDeduct;

  /// No description provided for @ptTax.
  ///
  /// In zh, this message translates to:
  /// **'所得稅'**
  String get ptTax;

  /// No description provided for @ptLabor.
  ///
  /// In zh, this message translates to:
  /// **'勞保'**
  String get ptLabor;

  /// No description provided for @ptPension.
  ///
  /// In zh, this message translates to:
  /// **'勞退'**
  String get ptPension;

  /// No description provided for @ptHealth.
  ///
  /// In zh, this message translates to:
  /// **'健保'**
  String get ptHealth;

  /// No description provided for @ptSupp.
  ///
  /// In zh, this message translates to:
  /// **'個人補充保費'**
  String get ptSupp;

  /// No description provided for @ptOtherDeduct.
  ///
  /// In zh, this message translates to:
  /// **'其他代扣款'**
  String get ptOtherDeduct;

  /// No description provided for @ptHoliday.
  ///
  /// In zh, this message translates to:
  /// **'例假日'**
  String get ptHoliday;

  /// No description provided for @ptEntries.
  ///
  /// In zh, this message translates to:
  /// **'{count} 筆'**
  String ptEntries(int count);

  /// No description provided for @demoMode.
  ///
  /// In zh, this message translates to:
  /// **'示範帳號'**
  String get demoMode;

  /// No description provided for @demoModeDetail.
  ///
  /// In zh, this message translates to:
  /// **'所有資料都是示範用，和自己的帳號分開'**
  String get demoModeDetail;

  /// No description provided for @drTitle.
  ///
  /// In zh, this message translates to:
  /// **'宿舍維修'**
  String get drTitle;

  /// No description provided for @drRequest.
  ///
  /// In zh, this message translates to:
  /// **'申請維修'**
  String get drRequest;

  /// No description provided for @drHistory.
  ///
  /// In zh, this message translates to:
  /// **'歷次申請'**
  String get drHistory;

  /// No description provided for @drNone.
  ///
  /// In zh, this message translates to:
  /// **'沒有申請紀錄'**
  String get drNone;

  /// No description provided for @drRoom.
  ///
  /// In zh, this message translates to:
  /// **'寢號及床位'**
  String get drRoom;

  /// No description provided for @drRoomHint.
  ///
  /// In zh, this message translates to:
  /// **'例：3316A、1325、A301、5108-1'**
  String get drRoomHint;

  /// No description provided for @drRoomInvalid.
  ///
  /// In zh, this message translates to:
  /// **'只接受 3316A、1325、A301、5108-1 這四種格式'**
  String get drRoomInvalid;

  /// No description provided for @drEmailHint.
  ///
  /// In zh, this message translates to:
  /// **'修好後寄到這裡'**
  String get drEmailHint;

  /// No description provided for @drEmailInvalid.
  ///
  /// In zh, this message translates to:
  /// **'E-mail 格式不正確'**
  String get drEmailInvalid;

  /// No description provided for @drMemo.
  ///
  /// In zh, this message translates to:
  /// **'維修項目及損壞情形'**
  String get drMemo;

  /// No description provided for @drMemoHint.
  ///
  /// In zh, this message translates to:
  /// **'哪裡壞了、什麼情形'**
  String get drMemoHint;

  /// No description provided for @drPresence.
  ///
  /// In zh, this message translates to:
  /// **'是否需要住宿生在場'**
  String get drPresence;

  /// No description provided for @drNoNeed.
  ///
  /// In zh, this message translates to:
  /// **'不需要'**
  String get drNoNeed;

  /// No description provided for @drNeed.
  ///
  /// In zh, this message translates to:
  /// **'需要在場'**
  String get drNeed;

  /// No description provided for @drNoNeedNote.
  ///
  /// In zh, this message translates to:
  /// **'管理員直接前往維修，修好後寄 E-mail 通知；請告知室友，貴重物品自行保管'**
  String get drNoNeedNote;

  /// No description provided for @drNeedNote.
  ///
  /// In zh, this message translates to:
  /// **'請到宿舍服務中心約維修時間'**
  String get drNeedNote;

  /// No description provided for @drRemember.
  ///
  /// In zh, this message translates to:
  /// **'記住寢號與 E-mail'**
  String get drRemember;

  /// No description provided for @drSubmitTitle.
  ///
  /// In zh, this message translates to:
  /// **'送出維修申請？'**
  String get drSubmitTitle;

  /// No description provided for @drResultTo.
  ///
  /// In zh, this message translates to:
  /// **'結果寄到 {email}'**
  String drResultTo(String email);

  /// No description provided for @payTitle.
  ///
  /// In zh, this message translates to:
  /// **'付款及所得'**
  String get payTitle;

  /// No description provided for @payYear.
  ///
  /// In zh, this message translates to:
  /// **'{year} 年'**
  String payYear(int year);

  /// No description provided for @payReceived.
  ///
  /// In zh, this message translates to:
  /// **'{year} 年已入帳・{count} 筆'**
  String payReceived(int year, int count);

  /// No description provided for @payMonth.
  ///
  /// In zh, this message translates to:
  /// **'{month} 月'**
  String payMonth(int month);

  /// No description provided for @payCase.
  ///
  /// In zh, this message translates to:
  /// **'案號'**
  String get payCase;

  /// No description provided for @payHandler.
  ///
  /// In zh, this message translates to:
  /// **'經手人'**
  String get payHandler;

  /// No description provided for @payAccount.
  ///
  /// In zh, this message translates to:
  /// **'入帳帳號'**
  String get payAccount;

  /// No description provided for @payInvoice.
  ///
  /// In zh, this message translates to:
  /// **'發票'**
  String get payInvoice;

  /// No description provided for @payNone.
  ///
  /// In zh, this message translates to:
  /// **'沒有付款紀錄'**
  String get payNone;

  /// No description provided for @incomeTitle.
  ///
  /// In zh, this message translates to:
  /// **'年度所得'**
  String get incomeTitle;

  /// No description provided for @incomeYear.
  ///
  /// In zh, this message translates to:
  /// **'{year} 年度'**
  String incomeYear(int year);

  /// No description provided for @incomeNet.
  ///
  /// In zh, this message translates to:
  /// **'給付淨額'**
  String get incomeNet;

  /// No description provided for @incomeGross.
  ///
  /// In zh, this message translates to:
  /// **'給付總額'**
  String get incomeGross;

  /// No description provided for @incomeTax.
  ///
  /// In zh, this message translates to:
  /// **'扣繳稅額'**
  String get incomeTax;

  /// No description provided for @incomePension.
  ///
  /// In zh, this message translates to:
  /// **'勞退自提'**
  String get incomePension;

  /// No description provided for @incomeDetail.
  ///
  /// In zh, this message translates to:
  /// **'所得明細表'**
  String get incomeDetail;

  /// No description provided for @incomeWithholding.
  ///
  /// In zh, this message translates to:
  /// **'扣繳憑單'**
  String get incomeWithholding;

  /// No description provided for @incomeNone.
  ///
  /// In zh, this message translates to:
  /// **'沒有所得資料'**
  String get incomeNone;

  /// No description provided for @attendanceRate.
  ///
  /// In zh, this message translates to:
  /// **'出席率'**
  String get attendanceRate;

  /// No description provided for @attendancePoints.
  ///
  /// In zh, this message translates to:
  /// **'分數 {points}'**
  String attendancePoints(String points);

  /// No description provided for @attendanceTakenUnit.
  ///
  /// In zh, this message translates to:
  /// **'次已記錄'**
  String get attendanceTakenUnit;

  /// No description provided for @attendanceSessions.
  ///
  /// In zh, this message translates to:
  /// **'上課時段'**
  String get attendanceSessions;

  /// No description provided for @attendanceNotTaken.
  ///
  /// In zh, this message translates to:
  /// **'尚未點名'**
  String get attendanceNotTaken;

  /// No description provided for @noAttendance.
  ///
  /// In zh, this message translates to:
  /// **'還沒有點名紀錄'**
  String get noAttendance;

  /// No description provided for @absenceHistory.
  ///
  /// In zh, this message translates to:
  /// **'個人請假表'**
  String get absenceHistory;

  /// No description provided for @noAbsences.
  ///
  /// In zh, this message translates to:
  /// **'沒有請假紀錄'**
  String get noAbsences;

  /// No description provided for @absenceNew.
  ///
  /// In zh, this message translates to:
  /// **'填寫請假單'**
  String get absenceNew;

  /// No description provided for @absenceCourse.
  ///
  /// In zh, this message translates to:
  /// **'課程'**
  String get absenceCourse;

  /// No description provided for @absenceDate.
  ///
  /// In zh, this message translates to:
  /// **'請假日期'**
  String get absenceDate;

  /// No description provided for @absenceType.
  ///
  /// In zh, this message translates to:
  /// **'請假類型'**
  String get absenceType;

  /// No description provided for @absenceType0.
  ///
  /// In zh, this message translates to:
  /// **'事假'**
  String get absenceType0;

  /// No description provided for @absenceType1.
  ///
  /// In zh, this message translates to:
  /// **'病假'**
  String get absenceType1;

  /// No description provided for @absenceType2.
  ///
  /// In zh, this message translates to:
  /// **'公假'**
  String get absenceType2;

  /// No description provided for @absenceType3.
  ///
  /// In zh, this message translates to:
  /// **'喪假'**
  String get absenceType3;

  /// No description provided for @absenceType4.
  ///
  /// In zh, this message translates to:
  /// **'娩假'**
  String get absenceType4;

  /// No description provided for @absenceMode.
  ///
  /// In zh, this message translates to:
  /// **'課程類型'**
  String get absenceMode;

  /// No description provided for @absenceInPerson.
  ///
  /// In zh, this message translates to:
  /// **'面授'**
  String get absenceInPerson;

  /// No description provided for @absenceOnline.
  ///
  /// In zh, this message translates to:
  /// **'同步課程'**
  String get absenceOnline;

  /// No description provided for @absenceRemark.
  ///
  /// In zh, this message translates to:
  /// **'備註'**
  String get absenceRemark;

  /// No description provided for @absenceWarning.
  ///
  /// In zh, this message translates to:
  /// **'只通知授課教師，不能取代學校的正式請假流程。'**
  String get absenceWarning;

  /// No description provided for @absenceSubmitTitle.
  ///
  /// In zh, this message translates to:
  /// **'送出請假單？'**
  String get absenceSubmitTitle;

  /// No description provided for @notifyDue.
  ///
  /// In zh, this message translates to:
  /// **'截止提醒'**
  String get notifyDue;

  /// No description provided for @notifyDueDetail.
  ///
  /// In zh, this message translates to:
  /// **'截止前 24 小時和 1 小時'**
  String get notifyDueDetail;

  /// No description provided for @notifyClass.
  ///
  /// In zh, this message translates to:
  /// **'上課提醒'**
  String get notifyClass;

  /// No description provided for @notifyClassDetail.
  ///
  /// In zh, this message translates to:
  /// **'上課前 10 分鐘'**
  String get notifyClassDetail;

  /// No description provided for @notifyNews.
  ///
  /// In zh, this message translates to:
  /// **'新通知與信件'**
  String get notifyNews;

  /// No description provided for @notifyNewsDetail.
  ///
  /// In zh, this message translates to:
  /// **'在背景檢查，時間由系統決定'**
  String get notifyNewsDetail;

  /// No description provided for @notifyDenied.
  ///
  /// In zh, this message translates to:
  /// **'通知權限已關閉，請到系統設定開啟'**
  String get notifyDenied;

  /// No description provided for @notifyTest.
  ///
  /// In zh, this message translates to:
  /// **'傳送測試通知'**
  String get notifyTest;

  /// No description provided for @notifyTestShown.
  ///
  /// In zh, this message translates to:
  /// **'通知運作正常'**
  String get notifyTestShown;

  /// No description provided for @reminderDue24.
  ///
  /// In zh, this message translates to:
  /// **'24 小時後截止'**
  String get reminderDue24;

  /// No description provided for @reminderDue1.
  ///
  /// In zh, this message translates to:
  /// **'1 小時後截止'**
  String get reminderDue1;

  /// No description provided for @reminderClass.
  ///
  /// In zh, this message translates to:
  /// **'10 分鐘後上課'**
  String get reminderClass;

  /// No description provided for @newMailFrom.
  ///
  /// In zh, this message translates to:
  /// **'{sender} 寄來新信件'**
  String newMailFrom(String sender);

  /// No description provided for @latestDue.
  ///
  /// In zh, this message translates to:
  /// **'最近截止'**
  String get latestDue;

  /// No description provided for @latestPost.
  ///
  /// In zh, this message translates to:
  /// **'最新公告'**
  String get latestPost;

  /// No description provided for @classesEndAt.
  ///
  /// In zh, this message translates to:
  /// **'課到 {time} 結束'**
  String classesEndAt(String time);

  /// No description provided for @demoUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'示範帳號無法使用這項功能'**
  String get demoUnavailable;

  /// No description provided for @demoEnter.
  ///
  /// In zh, this message translates to:
  /// **'以示範帳號體驗'**
  String get demoEnter;

  /// No description provided for @appTagline.
  ///
  /// In zh, this message translates to:
  /// **'中正大學的課表、eCourse2 與校務系統'**
  String get appTagline;

  /// No description provided for @tools.
  ///
  /// In zh, this message translates to:
  /// **'小工具'**
  String get tools;

  /// No description provided for @toolBus.
  ///
  /// In zh, this message translates to:
  /// **'公車'**
  String get toolBus;

  /// No description provided for @toolCountdown.
  ///
  /// In zh, this message translates to:
  /// **'學期倒數'**
  String get toolCountdown;

  /// No description provided for @busLive.
  ///
  /// In zh, this message translates to:
  /// **'即時動態'**
  String get busLive;

  /// No description provided for @daysUnit.
  ///
  /// In zh, this message translates to:
  /// **'天'**
  String get daysUnit;

  /// No description provided for @termWeek.
  ///
  /// In zh, this message translates to:
  /// **'學期進行到第 {week} 週・共 {weeks} 週'**
  String termWeek(int week, int weeks);

  /// No description provided for @countdownUpcoming.
  ///
  /// In zh, this message translates to:
  /// **'接下來'**
  String get countdownUpcoming;

  /// No description provided for @countdownToday.
  ///
  /// In zh, this message translates to:
  /// **'今天'**
  String get countdownToday;

  /// No description provided for @countdownEnded.
  ///
  /// In zh, this message translates to:
  /// **'這學年的行事曆已經結束'**
  String get countdownEnded;

  /// No description provided for @ecourseMaintenance.
  ///
  /// In zh, this message translates to:
  /// **'eCourse2 維護中，請稍後再試'**
  String get ecourseMaintenance;

  /// No description provided for @useCampusSystems.
  ///
  /// In zh, this message translates to:
  /// **'使用校務系統'**
  String get useCampusSystems;

  /// No description provided for @signIn.
  ///
  /// In zh, this message translates to:
  /// **'登入'**
  String get signIn;

  /// Widget label above the next school day's first class; day is 明天 or a weekday.
  ///
  /// In zh, this message translates to:
  /// **'{day}第一堂'**
  String firstClassOn(String day);

  /// No description provided for @nothingDueThisWeek.
  ///
  /// In zh, this message translates to:
  /// **'本週沒有到期項目'**
  String get nothingDueThisWeek;

  /// No description provided for @termWeekShort.
  ///
  /// In zh, this message translates to:
  /// **'第 {week} 週・共 {weeks} 週'**
  String termWeekShort(int week, int weeks);

  /// No description provided for @classesUnit.
  ///
  /// In zh, this message translates to:
  /// **'堂'**
  String get classesUnit;

  /// No description provided for @itemsUnit.
  ///
  /// In zh, this message translates to:
  /// **'項'**
  String get itemsUnit;

  /// No description provided for @ecourseInMaintenance.
  ///
  /// In zh, this message translates to:
  /// **'eCourse2 維護中'**
  String get ecourseInMaintenance;

  /// No description provided for @maintenanceChecking.
  ///
  /// In zh, this message translates to:
  /// **'檢查中'**
  String get maintenanceChecking;

  /// No description provided for @ecourseBack.
  ///
  /// In zh, this message translates to:
  /// **'eCourse2 已恢復'**
  String get ecourseBack;

  /// No description provided for @savedData.
  ///
  /// In zh, this message translates to:
  /// **'已存資料'**
  String get savedData;

  /// No description provided for @campusSystems.
  ///
  /// In zh, this message translates to:
  /// **'校務系統'**
  String get campusSystems;

  /// No description provided for @savedItems.
  ///
  /// In zh, this message translates to:
  /// **'{count} 筆'**
  String savedItems(int count);

  /// No description provided for @onThisDevice.
  ///
  /// In zh, this message translates to:
  /// **'這台裝置上'**
  String get onThisDevice;

  /// No description provided for @savedCourses.
  ///
  /// In zh, this message translates to:
  /// **'課程與課表'**
  String get savedCourses;

  /// No description provided for @savedContents.
  ///
  /// In zh, this message translates to:
  /// **'課程內容'**
  String get savedContents;

  /// No description provided for @savedWork.
  ///
  /// In zh, this message translates to:
  /// **'作業與測驗'**
  String get savedWork;

  /// No description provided for @savedForums.
  ///
  /// In zh, this message translates to:
  /// **'公告與討論'**
  String get savedForums;

  /// No description provided for @savedMessages.
  ///
  /// In zh, this message translates to:
  /// **'通知與信件'**
  String get savedMessages;

  /// No description provided for @savedCalendar.
  ///
  /// In zh, this message translates to:
  /// **'待辦與行事曆'**
  String get savedCalendar;

  /// No description provided for @savedOther.
  ///
  /// In zh, this message translates to:
  /// **'其他'**
  String get savedOther;

  /// No description provided for @signedIn.
  ///
  /// In zh, this message translates to:
  /// **'已登入'**
  String get signedIn;

  /// No description provided for @signInExpired.
  ///
  /// In zh, this message translates to:
  /// **'登入已失效'**
  String get signInExpired;

  /// No description provided for @maintenance.
  ///
  /// In zh, this message translates to:
  /// **'維護中'**
  String get maintenance;

  /// No description provided for @schoolCalendar.
  ///
  /// In zh, this message translates to:
  /// **'校務行事曆'**
  String get schoolCalendar;

  /// No description provided for @dlShapes.
  ///
  /// In zh, this message translates to:
  /// **'形狀與動態'**
  String get dlShapes;

  /// No description provided for @busDeparts.
  ///
  /// In zh, this message translates to:
  /// **'{stop} {time} 發車'**
  String busDeparts(String stop, String time);

  /// No description provided for @busRoutes.
  ///
  /// In zh, this message translates to:
  /// **'路線'**
  String get busRoutes;

  /// No description provided for @busFares.
  ///
  /// In zh, this message translates to:
  /// **'票價'**
  String get busFares;

  /// No description provided for @busFareKinds.
  ///
  /// In zh, this message translates to:
  /// **'全票／半票'**
  String get busFareKinds;

  /// No description provided for @busDirectionFrom.
  ///
  /// In zh, this message translates to:
  /// **'{direction}・{stop}發車'**
  String busDirectionFrom(String direction, String stop);

  /// No description provided for @busStartsOn.
  ///
  /// In zh, this message translates to:
  /// **'{date} 起行駛'**
  String busStartsOn(String date);

  /// No description provided for @busNoTrips.
  ///
  /// In zh, this message translates to:
  /// **'本週沒有班次'**
  String get busNoTrips;

  /// No description provided for @busDepartsShort.
  ///
  /// In zh, this message translates to:
  /// **'發車'**
  String get busDepartsShort;

  /// No description provided for @busUpNext.
  ///
  /// In zh, this message translates to:
  /// **'接下來'**
  String get busUpNext;

  /// No description provided for @takeAttendance.
  ///
  /// In zh, this message translates to:
  /// **'點名'**
  String get takeAttendance;

  /// No description provided for @demoAttendance.
  ///
  /// In zh, this message translates to:
  /// **'QR Code 點名示範'**
  String get demoAttendance;

  /// No description provided for @demoAttendanceCode.
  ///
  /// In zh, this message translates to:
  /// **'示範 QR Code'**
  String get demoAttendanceCode;

  /// No description provided for @demoAttendanceScan.
  ///
  /// In zh, this message translates to:
  /// **'模擬掃描'**
  String get demoAttendanceScan;

  /// No description provided for @demoAttendanceConfirm.
  ///
  /// In zh, this message translates to:
  /// **'已掃描示範 QR Code。送出後會模擬登記出席。'**
  String get demoAttendanceConfirm;

  /// No description provided for @demoAttendanceSuccess.
  ///
  /// In zh, this message translates to:
  /// **'示範點名成功'**
  String get demoAttendanceSuccess;

  /// No description provided for @notAttendanceCode.
  ///
  /// In zh, this message translates to:
  /// **'不是點名的 QR Code'**
  String get notAttendanceCode;

  /// No description provided for @cameraUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'無法使用相機，請到設定開啟相機權限'**
  String get cameraUnavailable;

  /// No description provided for @flashlight.
  ///
  /// In zh, this message translates to:
  /// **'手電筒'**
  String get flashlight;

  /// No description provided for @about.
  ///
  /// In zh, this message translates to:
  /// **'關於'**
  String get about;

  /// No description provided for @contributors.
  ///
  /// In zh, this message translates to:
  /// **'貢獻者'**
  String get contributors;

  /// No description provided for @project.
  ///
  /// In zh, this message translates to:
  /// **'專案'**
  String get project;

  /// No description provided for @openSourceLicenses.
  ///
  /// In zh, this message translates to:
  /// **'開放原始碼授權'**
  String get openSourceLicenses;

  /// No description provided for @sendFailed.
  ///
  /// In zh, this message translates to:
  /// **'沒有送出，請再試一次'**
  String get sendFailed;

  /// No description provided for @reply.
  ///
  /// In zh, this message translates to:
  /// **'回覆'**
  String get reply;

  /// No description provided for @replyToThread.
  ///
  /// In zh, this message translates to:
  /// **'回覆這則討論'**
  String get replyToThread;

  /// No description provided for @replyingTo.
  ///
  /// In zh, this message translates to:
  /// **'回覆 {name}'**
  String replyingTo(String name);

  /// No description provided for @newDiscussion.
  ///
  /// In zh, this message translates to:
  /// **'新增討論'**
  String get newDiscussion;

  /// No description provided for @subject.
  ///
  /// In zh, this message translates to:
  /// **'主旨'**
  String get subject;

  /// No description provided for @messageBody.
  ///
  /// In zh, this message translates to:
  /// **'內容'**
  String get messageBody;

  /// No description provided for @cancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get cancel;

  /// No description provided for @submissionComments.
  ///
  /// In zh, this message translates to:
  /// **'繳交留言'**
  String get submissionComments;

  /// No description provided for @commentHint.
  ///
  /// In zh, this message translates to:
  /// **'留言給老師與助教'**
  String get commentHint;

  /// No description provided for @deleteComment.
  ///
  /// In zh, this message translates to:
  /// **'刪除這則留言？'**
  String get deleteComment;

  /// No description provided for @delete.
  ///
  /// In zh, this message translates to:
  /// **'刪除'**
  String get delete;

  /// No description provided for @markUnread.
  ///
  /// In zh, this message translates to:
  /// **'標為未讀'**
  String get markUnread;

  /// No description provided for @compose.
  ///
  /// In zh, this message translates to:
  /// **'寫信'**
  String get compose;

  /// No description provided for @navMessages.
  ///
  /// In zh, this message translates to:
  /// **'訊息'**
  String get navMessages;

  /// No description provided for @earlier.
  ///
  /// In zh, this message translates to:
  /// **'較早'**
  String get earlier;

  /// No description provided for @msgForum.
  ///
  /// In zh, this message translates to:
  /// **'討論'**
  String get msgForum;

  /// No description provided for @msgAssignment.
  ///
  /// In zh, this message translates to:
  /// **'作業'**
  String get msgAssignment;

  /// No description provided for @recipients.
  ///
  /// In zh, this message translates to:
  /// **'收件者'**
  String get recipients;

  /// No description provided for @searchPeople.
  ///
  /// In zh, this message translates to:
  /// **'搜尋其他人'**
  String get searchPeople;

  /// No description provided for @sendTo.
  ///
  /// In zh, this message translates to:
  /// **'寄到'**
  String get sendTo;

  /// No description provided for @addRecipient.
  ///
  /// In zh, this message translates to:
  /// **'加入收件者'**
  String get addRecipient;

  /// No description provided for @done.
  ///
  /// In zh, this message translates to:
  /// **'完成'**
  String get done;

  /// No description provided for @mailSent.
  ///
  /// In zh, this message translates to:
  /// **'已寄出'**
  String get mailSent;

  /// No description provided for @staff.
  ///
  /// In zh, this message translates to:
  /// **'老師與助教'**
  String get staff;

  /// No description provided for @others.
  ///
  /// In zh, this message translates to:
  /// **'其他人'**
  String get others;

  /// No description provided for @commitCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 次提交'**
  String commitCount(int count);

  /// No description provided for @dormNetTitle.
  ///
  /// In zh, this message translates to:
  /// **'宿網'**
  String get dormNetTitle;

  /// No description provided for @dormNetToday.
  ///
  /// In zh, this message translates to:
  /// **'今日流量 · 00:00 重置'**
  String get dormNetToday;

  /// No description provided for @dormNetOk.
  ///
  /// In zh, this message translates to:
  /// **'連線正常'**
  String get dormNetOk;

  /// No description provided for @dormNetNotApplied.
  ///
  /// In zh, this message translates to:
  /// **'尚未申請'**
  String get dormNetNotApplied;

  /// No description provided for @dormNetApply.
  ///
  /// In zh, this message translates to:
  /// **'申請宿網'**
  String get dormNetApply;

  /// No description provided for @dormNetSuspended.
  ///
  /// In zh, this message translates to:
  /// **'目前停用'**
  String get dormNetSuspended;

  /// No description provided for @dormNetUnsuspend.
  ///
  /// In zh, this message translates to:
  /// **'申請復線'**
  String get dormNetUnsuspend;

  /// No description provided for @dormNetAllStopped.
  ///
  /// In zh, this message translates to:
  /// **'名下所有設備都已停用'**
  String get dormNetAllStopped;

  /// No description provided for @dormNetUnsuspendHint.
  ///
  /// In zh, this message translates to:
  /// **'清除病毒或重灌、更新系統後申請復線；罰則結束後隔天 00:00 恢復。'**
  String get dormNetUnsuspendHint;

  /// No description provided for @dormNetWifi.
  ///
  /// In zh, this message translates to:
  /// **'Wi-Fi 裝置'**
  String get dormNetWifi;

  /// No description provided for @dormNetCards.
  ///
  /// In zh, this message translates to:
  /// **'有線 MAC'**
  String get dormNetCards;

  /// No description provided for @dormNetBreaks.
  ///
  /// In zh, this message translates to:
  /// **'斷線紀錄'**
  String get dormNetBreaks;

  /// No description provided for @dormNetNone.
  ///
  /// In zh, this message translates to:
  /// **'沒有紀錄'**
  String get dormNetNone;

  /// No description provided for @dormNetRestored.
  ///
  /// In zh, this message translates to:
  /// **'已復線'**
  String get dormNetRestored;

  /// No description provided for @dormNetStillOff.
  ///
  /// In zh, this message translates to:
  /// **'停用中'**
  String get dormNetStillOff;

  /// No description provided for @dormNetEditDevices.
  ///
  /// In zh, this message translates to:
  /// **'編輯裝置'**
  String get dormNetEditDevices;

  /// No description provided for @dormNetOffices.
  ///
  /// In zh, this message translates to:
  /// **'宿網辦公室'**
  String get dormNetOffices;

  /// No description provided for @dormNetOpenNow.
  ///
  /// In zh, this message translates to:
  /// **'值班中'**
  String get dormNetOpenNow;

  /// No description provided for @dormNetClosed.
  ///
  /// In zh, this message translates to:
  /// **'已結束'**
  String get dormNetClosed;

  /// No description provided for @dormNetMeet.
  ///
  /// In zh, this message translates to:
  /// **'線上客服'**
  String get dormNetMeet;

  /// No description provided for @dormNetMeetHours.
  ///
  /// In zh, this message translates to:
  /// **'Google Meet · 每晚 19:00–22:00'**
  String get dormNetMeetHours;

  /// No description provided for @dormNetDevices.
  ///
  /// In zh, this message translates to:
  /// **'裝置'**
  String get dormNetDevices;

  /// No description provided for @dormNetDevicesNote.
  ///
  /// In zh, this message translates to:
  /// **'最多 3 張網卡・Wi-Fi 同時 2 台'**
  String get dormNetDevicesNote;

  /// No description provided for @dormNetWired.
  ///
  /// In zh, this message translates to:
  /// **'有線'**
  String get dormNetWired;

  /// No description provided for @dormNetPrivateMac.
  ///
  /// In zh, this message translates to:
  /// **'手機請關閉「私人 Wi-Fi 位址」'**
  String get dormNetPrivateMac;

  /// No description provided for @dormNetEditCards.
  ///
  /// In zh, this message translates to:
  /// **'新增或修改網卡'**
  String get dormNetEditCards;

  /// No description provided for @dormNetFee.
  ///
  /// In zh, this message translates to:
  /// **'本學期費用'**
  String get dormNetFee;

  /// No description provided for @dormNetFeeWhen.
  ///
  /// In zh, this message translates to:
  /// **'申請時間'**
  String get dormNetFeeWhen;

  /// No description provided for @dormNetFeePay.
  ///
  /// In zh, this message translates to:
  /// **'繳費'**
  String get dormNetFeePay;

  /// No description provided for @dormNetFeeRefund.
  ///
  /// In zh, this message translates to:
  /// **'退費'**
  String get dormNetFeeRefund;

  /// No description provided for @dormNetSlip.
  ///
  /// In zh, this message translates to:
  /// **'下載繳費單'**
  String get dormNetSlip;

  /// No description provided for @dormNetSlipHint.
  ///
  /// In zh, this message translates to:
  /// **'台灣 Pay、ATM、網銀、超商；現金到資訊處 219'**
  String get dormNetSlipHint;

  /// No description provided for @dormNetReceipt.
  ///
  /// In zh, this message translates to:
  /// **'上傳繳費收據'**
  String get dormNetReceipt;

  /// No description provided for @dormNetReceiptHint.
  ///
  /// In zh, this message translates to:
  /// **'電子繳費入帳要 1–14 天，上傳可先處理'**
  String get dormNetReceiptHint;

  /// No description provided for @dormNetRules.
  ///
  /// In zh, this message translates to:
  /// **'使用規範'**
  String get dormNetRules;

  /// No description provided for @dormNetRuleTraffic.
  ///
  /// In zh, this message translates to:
  /// **'100 GiB / 天'**
  String get dormNetRuleTraffic;

  /// No description provided for @dormNetRuleTrafficHint.
  ///
  /// In zh, this message translates to:
  /// **'有線與 Wi-Fi 合計，超量隔天 00:10 自動恢復'**
  String get dormNetRuleTrafficHint;

  /// No description provided for @dormNetRuleVirus.
  ///
  /// In zh, this message translates to:
  /// **'中毒全停'**
  String get dormNetRuleVirus;

  /// No description provided for @dormNetRuleVirusHint.
  ///
  /// In zh, this message translates to:
  /// **'一台中毒，名下設備都停；處理後申請復線'**
  String get dormNetRuleVirusHint;

  /// No description provided for @dormNetRuleShare.
  ///
  /// In zh, this message translates to:
  /// **'不可分享'**
  String get dormNetRuleShare;

  /// No description provided for @dormNetRuleShareHint.
  ///
  /// In zh, this message translates to:
  /// **'IP 分享器、基地台、架站都禁止'**
  String get dormNetRuleShareHint;

  /// No description provided for @dormNetRuleMove.
  ///
  /// In zh, this message translates to:
  /// **'換床位'**
  String get dormNetRuleMove;

  /// No description provided for @dormNetRuleMoveHint.
  ///
  /// In zh, this message translates to:
  /// **'帶換床證明與學生證到宿網辦公室'**
  String get dormNetRuleMoveHint;

  /// No description provided for @dormNetNews.
  ///
  /// In zh, this message translates to:
  /// **'宿網公告'**
  String get dormNetNews;

  /// No description provided for @dormNetHelp.
  ///
  /// In zh, this message translates to:
  /// **'幫助'**
  String get dormNetHelp;

  /// No description provided for @dormNetTutorial.
  ///
  /// In zh, this message translates to:
  /// **'使用教學'**
  String get dormNetTutorial;

  /// No description provided for @dormNetTutorialHint.
  ///
  /// In zh, this message translates to:
  /// **'查網卡號碼、網路設定、影片'**
  String get dormNetTutorialHint;

  /// No description provided for @dormNetFaq.
  ///
  /// In zh, this message translates to:
  /// **'常見問題'**
  String get dormNetFaq;

  /// No description provided for @dormNetReport.
  ///
  /// In zh, this message translates to:
  /// **'問題回報'**
  String get dormNetReport;

  /// No description provided for @dormNetReportHint.
  ///
  /// In zh, this message translates to:
  /// **'宿網回報系統'**
  String get dormNetReportHint;

  /// No description provided for @dormNetLeft.
  ///
  /// In zh, this message translates to:
  /// **'剩 {left} GiB'**
  String dormNetLeft(String left);

  /// No description provided for @dormNetLastBed.
  ///
  /// In zh, this message translates to:
  /// **'上學期床位 {bed}'**
  String dormNetLastBed(String bed);

  /// No description provided for @dormNetTimes.
  ///
  /// In zh, this message translates to:
  /// **'{count} 次'**
  String dormNetTimes(int count);

  /// No description provided for @dormNetWifiOf.
  ///
  /// In zh, this message translates to:
  /// **'Wi-Fi {count} / {limit} 台'**
  String dormNetWifiOf(int count, int limit);

  /// No description provided for @dormNetBreakTime.
  ///
  /// In zh, this message translates to:
  /// **'{from} 斷線 · {until} 復線'**
  String dormNetBreakTime(String from, String until);

  /// No description provided for @dormNetBreakSince.
  ///
  /// In zh, this message translates to:
  /// **'{from} 起'**
  String dormNetBreakSince(String from);

  /// No description provided for @dormNetFeePeriod.
  ///
  /// In zh, this message translates to:
  /// **'{period, select, fall0{開學－10/31} fall1{11 月} fall2{12 月} fall3{1 月－寒假} spring0{開學－3/31} spring1{4 月} spring2{5 月} other{6 月－暑假}}'**
  String dormNetFeePeriod(String period);

  /// No description provided for @dormNetTraffic.
  ///
  /// In zh, this message translates to:
  /// **'今日流量'**
  String get dormNetTraffic;

  /// No description provided for @dormNetAfterApply.
  ///
  /// In zh, this message translates to:
  /// **'申請後開始計算'**
  String get dormNetAfterApply;

  /// No description provided for @dormNetOnApply.
  ///
  /// In zh, this message translates to:
  /// **'申請時填寫'**
  String get dormNetOnApply;

  /// No description provided for @dormNetNth.
  ///
  /// In zh, this message translates to:
  /// **'第 {count} 次'**
  String dormNetNth(int count);

  /// No description provided for @dormNetPenalty.
  ///
  /// In zh, this message translates to:
  /// **'罰則 {days} 天'**
  String dormNetPenalty(int days);

  /// No description provided for @dormNetFeeUntil.
  ///
  /// In zh, this message translates to:
  /// **'{period, select, fall0{10/31 前} fall1{11/30 前} fall2{12/31 前} fall3{寒假結束前} spring0{3/31 前} spring1{4/30 前} spring2{5/31 前} other{暑假結束前}} {fee} 元'**
  String dormNetFeeUntil(String period, int fee);

  /// No description provided for @pageStages.
  ///
  /// In zh, this message translates to:
  /// **'頁面階段'**
  String get pageStages;

  /// No description provided for @stageAlpha.
  ///
  /// In zh, this message translates to:
  /// **'未經測試'**
  String get stageAlpha;

  /// No description provided for @stageBeta.
  ///
  /// In zh, this message translates to:
  /// **'部分測試'**
  String get stageBeta;

  /// No description provided for @stagesHelp.
  ///
  /// In zh, this message translates to:
  /// **'標示 ALPHA 或 BETA 的頁面未經完整測試，歡迎回報遇到的問題。'**
  String get stagesHelp;

  /// No description provided for @reportIssue.
  ///
  /// In zh, this message translates to:
  /// **'回報問題'**
  String get reportIssue;

  /// No description provided for @issueTemplate.
  ///
  /// In zh, this message translates to:
  /// **'頁面：\n狀況：\n\nApp {version}・{platform}'**
  String issueTemplate(String version, String platform);

  /// No description provided for @stageAlphaDetail.
  ///
  /// In zh, this message translates to:
  /// **'資料與操作可能有誤'**
  String get stageAlphaDetail;

  /// No description provided for @stageBetaDetail.
  ///
  /// In zh, this message translates to:
  /// **'未涵蓋所有帳號狀態'**
  String get stageBetaDetail;

  /// No description provided for @noMatchingPeople.
  ///
  /// In zh, this message translates to:
  /// **'沒有符合的人'**
  String get noMatchingPeople;

  /// No description provided for @sendUnconfirmed.
  ///
  /// In zh, this message translates to:
  /// **'無法確認是否已寄出'**
  String get sendUnconfirmed;

  /// No description provided for @viewSentMail.
  ///
  /// In zh, this message translates to:
  /// **'查看寄件備份'**
  String get viewSentMail;

  /// No description provided for @sentMail.
  ///
  /// In zh, this message translates to:
  /// **'寄件備份'**
  String get sentMail;

  /// No description provided for @mailTo.
  ///
  /// In zh, this message translates to:
  /// **'給 {names}'**
  String mailTo(String names);

  /// No description provided for @noSentMail.
  ///
  /// In zh, this message translates to:
  /// **'沒有寄出的信件'**
  String get noSentMail;

  /// No description provided for @folderInbox.
  ///
  /// In zh, this message translates to:
  /// **'收件'**
  String get folderInbox;

  /// No description provided for @folderStarred.
  ///
  /// In zh, this message translates to:
  /// **'星號'**
  String get folderStarred;

  /// No description provided for @folderDrafts.
  ///
  /// In zh, this message translates to:
  /// **'草稿'**
  String get folderDrafts;

  /// No description provided for @folderSent.
  ///
  /// In zh, this message translates to:
  /// **'寄件'**
  String get folderSent;

  /// No description provided for @folderTrash.
  ///
  /// In zh, this message translates to:
  /// **'垃圾'**
  String get folderTrash;

  /// No description provided for @starMail.
  ///
  /// In zh, this message translates to:
  /// **'加上星號'**
  String get starMail;

  /// No description provided for @unstarMail.
  ///
  /// In zh, this message translates to:
  /// **'移除星號'**
  String get unstarMail;

  /// No description provided for @restoreMail.
  ///
  /// In zh, this message translates to:
  /// **'還原'**
  String get restoreMail;

  /// No description provided for @discardDraft.
  ///
  /// In zh, this message translates to:
  /// **'捨棄'**
  String get discardDraft;

  /// No description provided for @discardDraftTitle.
  ///
  /// In zh, this message translates to:
  /// **'捨棄這份草稿？'**
  String get discardDraftTitle;

  /// No description provided for @editDraft.
  ///
  /// In zh, this message translates to:
  /// **'繼續編輯'**
  String get editDraft;

  /// No description provided for @emptyTrash.
  ///
  /// In zh, this message translates to:
  /// **'清空垃圾桶'**
  String get emptyTrash;

  /// No description provided for @emptyTrashTitle.
  ///
  /// In zh, this message translates to:
  /// **'清空垃圾桶？'**
  String get emptyTrashTitle;

  /// No description provided for @emptyTrashBody.
  ///
  /// In zh, this message translates to:
  /// **'垃圾桶裡的信件會永久刪除。'**
  String get emptyTrashBody;

  /// No description provided for @emptyTrashAction.
  ///
  /// In zh, this message translates to:
  /// **'清空'**
  String get emptyTrashAction;

  /// No description provided for @themeColors.
  ///
  /// In zh, this message translates to:
  /// **'主題'**
  String get themeColors;

  /// No description provided for @themeDefault.
  ///
  /// In zh, this message translates to:
  /// **'預設'**
  String get themeDefault;

  /// No description provided for @themeWallpaper.
  ///
  /// In zh, this message translates to:
  /// **'桌布顏色'**
  String get themeWallpaper;

  /// No description provided for @androidOnly.
  ///
  /// In zh, this message translates to:
  /// **'僅限 Android 12 以上'**
  String get androidOnly;

  /// No description provided for @version.
  ///
  /// In zh, this message translates to:
  /// **'版本'**
  String get version;

  /// No description provided for @versionLatest.
  ///
  /// In zh, this message translates to:
  /// **'最新版本'**
  String get versionLatest;

  /// No description provided for @versionCurrent.
  ///
  /// In zh, this message translates to:
  /// **'目前 {version}'**
  String versionCurrent(String version);

  /// No description provided for @versionUpdatable.
  ///
  /// In zh, this message translates to:
  /// **'可以更新'**
  String get versionUpdatable;

  /// No description provided for @versionChecked.
  ///
  /// In zh, this message translates to:
  /// **'剛剛檢查'**
  String get versionChecked;

  /// No description provided for @versionChecking.
  ///
  /// In zh, this message translates to:
  /// **'檢查中'**
  String get versionChecking;

  /// No description provided for @versionCheckFailed.
  ///
  /// In zh, this message translates to:
  /// **'無法檢查'**
  String get versionCheckFailed;

  /// No description provided for @checkUpdate.
  ///
  /// In zh, this message translates to:
  /// **'檢查更新'**
  String get checkUpdate;

  /// No description provided for @update.
  ///
  /// In zh, this message translates to:
  /// **'更新'**
  String get update;

  /// No description provided for @whatsNewIn.
  ///
  /// In zh, this message translates to:
  /// **'{version} 新功能'**
  String whatsNewIn(String version);

  /// No description provided for @openInEcourse.
  ///
  /// In zh, this message translates to:
  /// **'在 eCourse2 開啟'**
  String get openInEcourse;

  /// No description provided for @campusSoftware.
  ///
  /// In zh, this message translates to:
  /// **'校園授權軟體'**
  String get campusSoftware;

  /// No description provided for @swDownloads.
  ///
  /// In zh, this message translates to:
  /// **'↓ {count} 次'**
  String swDownloads(int count);

  /// No description provided for @swOnSite.
  ///
  /// In zh, this message translates to:
  /// **'到網站下載'**
  String get swOnSite;

  /// No description provided for @swLink.
  ///
  /// In zh, this message translates to:
  /// **'連結'**
  String get swLink;

  /// No description provided for @swHere.
  ///
  /// In zh, this message translates to:
  /// **'啟用與說明'**
  String get swHere;

  /// No description provided for @swHereHint.
  ///
  /// In zh, this message translates to:
  /// **'在 App 開啟'**
  String get swHereHint;

  /// No description provided for @swInstallers.
  ///
  /// In zh, this message translates to:
  /// **'安裝檔'**
  String get swInstallers;

  /// No description provided for @calUpcoming.
  ///
  /// In zh, this message translates to:
  /// **'接下來'**
  String get calUpcoming;

  /// No description provided for @calThisMonth.
  ///
  /// In zh, this message translates to:
  /// **'本月'**
  String get calThisMonth;

  /// No description provided for @calNothingAhead.
  ///
  /// In zh, this message translates to:
  /// **'沒有接下來的事項'**
  String get calNothingAhead;

  /// No description provided for @search.
  ///
  /// In zh, this message translates to:
  /// **'搜尋'**
  String get search;

  /// No description provided for @paletteHint.
  ///
  /// In zh, this message translates to:
  /// **'前往課程、作業或頁面'**
  String get paletteHint;

  /// No description provided for @palettePages.
  ///
  /// In zh, this message translates to:
  /// **'頁面'**
  String get palettePages;

  /// No description provided for @paletteSelect.
  ///
  /// In zh, this message translates to:
  /// **'選擇'**
  String get paletteSelect;

  /// No description provided for @openCourse.
  ///
  /// In zh, this message translates to:
  /// **'開啟課程'**
  String get openCourse;

  /// No description provided for @within14Days.
  ///
  /// In zh, this message translates to:
  /// **'14 天內'**
  String get within14Days;

  /// No description provided for @sidebar.
  ///
  /// In zh, this message translates to:
  /// **'側欄'**
  String get sidebar;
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
      <String>['en', 'ja', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
