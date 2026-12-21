import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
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
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In tr, this message translates to:
  /// **'Visal'**
  String get appTitle;

  /// No description provided for @welcomeTagline.
  ///
  /// In tr, this message translates to:
  /// **'Sadece ikiniz için tasarlandı.'**
  String get welcomeTagline;

  /// No description provided for @start.
  ///
  /// In tr, this message translates to:
  /// **'Başlayalım'**
  String get start;

  /// No description provided for @loginTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar hoş geldin'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'İkinize ait dünyaya giriş yapın.'**
  String get loginSubtitle;

  /// No description provided for @email.
  ///
  /// In tr, this message translates to:
  /// **'E-posta'**
  String get email;

  /// No description provided for @password.
  ///
  /// In tr, this message translates to:
  /// **'Şifre'**
  String get password;

  /// No description provided for @forgotPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifremi unuttum'**
  String get forgotPassword;

  /// No description provided for @signIn.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Yap'**
  String get signIn;

  /// No description provided for @noAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın yok mu?'**
  String get noAccount;

  /// No description provided for @createAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesap oluştur'**
  String get createAccount;

  /// No description provided for @skip.
  ///
  /// In tr, this message translates to:
  /// **'Atla'**
  String get skip;

  /// No description provided for @continueLabel.
  ///
  /// In tr, this message translates to:
  /// **'Devam'**
  String get continueLabel;

  /// No description provided for @haveAccount.
  ///
  /// In tr, this message translates to:
  /// **'Zaten hesabım var'**
  String get haveAccount;

  /// No description provided for @onboardTitle1.
  ///
  /// In tr, this message translates to:
  /// **'Sadece ikiniz.'**
  String get onboardTitle1;

  /// No description provided for @onboardText1.
  ///
  /// In tr, this message translates to:
  /// **'Başka kullanıcılar, takipçiler veya keşfet yok. VISAL yalnızca size ait.'**
  String get onboardText1;

  /// No description provided for @onboardTitle2.
  ///
  /// In tr, this message translates to:
  /// **'Anılarınız bir arada.'**
  String get onboardTitle2;

  /// No description provided for @onboardText2.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraflarınızı, özel günlerinizi ve birlikte yaşadığınız anları saklayın.'**
  String get onboardText2;

  /// No description provided for @onboardTitle3.
  ///
  /// In tr, this message translates to:
  /// **'Daha yakın.'**
  String get onboardTitle3;

  /// No description provided for @onboardText3.
  ///
  /// In tr, this message translates to:
  /// **'Sohbet edin, günlük soruları cevaplayın ve ilişkinizin küçük anlarını paylaşın.'**
  String get onboardText3;

  /// No description provided for @onboardTitle4.
  ///
  /// In tr, this message translates to:
  /// **'Mahremiyet önce gelir.'**
  String get onboardTitle4;

  /// No description provided for @onboardText4.
  ///
  /// In tr, this message translates to:
  /// **'VISAL iki kişinin özel alanı olarak tasarlandı.'**
  String get onboardText4;

  /// No description provided for @registerSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Birkaç adımda ikinize ait alanı kurun.'**
  String get registerSubtitle;

  /// No description provided for @nameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Adın'**
  String get nameLabel;

  /// No description provided for @betaCodeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Beta davet kodu'**
  String get betaCodeLabel;

  /// No description provided for @betaCodeHint.
  ///
  /// In tr, this message translates to:
  /// **'Beta davet kodunu gir'**
  String get betaCodeHint;

  /// No description provided for @passwordRepeat.
  ///
  /// In tr, this message translates to:
  /// **'Şifre (tekrar)'**
  String get passwordRepeat;

  /// No description provided for @passwordsDontMatch.
  ///
  /// In tr, this message translates to:
  /// **'Şifreler eşleşmiyor'**
  String get passwordsDontMatch;

  /// No description provided for @registerTerms.
  ///
  /// In tr, this message translates to:
  /// **'Hesap oluşturarak Kullanım Koşulları ve Gizlilik Politikası\'nı kabul etmiş olursunuz. Verileriniz yalnızca siz ve partneriniz tarafından görülebilir.'**
  String get registerTerms;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In tr, this message translates to:
  /// **'Zaten hesabın var mı?'**
  String get alreadyHaveAccount;

  /// No description provided for @betaInfoWhat.
  ///
  /// In tr, this message translates to:
  /// **'Beta davet kodu nedir?'**
  String get betaInfoWhat;

  /// No description provided for @betaInfoBody.
  ///
  /// In tr, this message translates to:
  /// **'Visal şu an kapalı beta aşamasında. Kodun olmadan hesap açılamaz.\n\n· Her kod bir çift içindir: sen ve partnerin aynı kodu kullanıp iki hesap açabilirsiniz.\n· Kod, uygulamayı geliştiren kişiden (admin@rslaltnpnr.com.tr) ya da seni davet eden çiftten gelir.\n· Kurulum: APK dosyasını indirip kurun, ardından kodu ve e-postanla kayıt olun.\n· Sorun ya da öneri için: Visal sayfasındaki beta formu veya admin@rslaltnpnr.com.tr.'**
  String get betaInfoBody;

  /// No description provided for @forgotTitle.
  ///
  /// In tr, this message translates to:
  /// **'Şifreni sıfırla'**
  String get forgotTitle;

  /// No description provided for @forgotSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'E-posta adresine bir sıfırlama bağlantısı göndereceğiz.'**
  String get forgotSubtitle;

  /// No description provided for @linkSent.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantı gönderildi'**
  String get linkSent;

  /// No description provided for @linkSentBody.
  ///
  /// In tr, this message translates to:
  /// **'{email} adresine gelen bağlantı ile yeni şifreni belirleyebilirsin.'**
  String linkSentBody(String email);

  /// No description provided for @backToLogin.
  ///
  /// In tr, this message translates to:
  /// **'Girişe dön'**
  String get backToLogin;

  /// No description provided for @sendLink.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantı Gönder'**
  String get sendLink;

  /// No description provided for @newPasswordTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni şifre'**
  String get newPasswordTitle;

  /// No description provided for @newPasswordSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın için yeni bir şifre belirle.'**
  String get newPasswordSubtitle;

  /// No description provided for @newPassword.
  ///
  /// In tr, this message translates to:
  /// **'Yeni şifre'**
  String get newPassword;

  /// No description provided for @newPasswordRepeat.
  ///
  /// In tr, this message translates to:
  /// **'Yeni şifre (tekrar)'**
  String get newPasswordRepeat;

  /// No description provided for @savePassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifreyi Kaydet'**
  String get savePassword;

  /// No description provided for @passwordSaved.
  ///
  /// In tr, this message translates to:
  /// **'Yeni şifren kaydedildi.'**
  String get passwordSaved;

  /// No description provided for @partner.
  ///
  /// In tr, this message translates to:
  /// **'Partnerin'**
  String get partner;

  /// No description provided for @pairingCodeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Partnerimin Kodu'**
  String get pairingCodeTitle;

  /// No description provided for @invalidCodeFormat.
  ///
  /// In tr, this message translates to:
  /// **'Kod VISAL-XXXXX biçiminde olmalı'**
  String get invalidCodeFormat;

  /// No description provided for @enterPartnerCode.
  ///
  /// In tr, this message translates to:
  /// **'Partnerinin paylaştığı kodu gir.'**
  String get enterPartnerCode;

  /// No description provided for @requestSent.
  ///
  /// In tr, this message translates to:
  /// **'İsteğin gönderildi'**
  String get requestSent;

  /// No description provided for @requestSentBody.
  ///
  /// In tr, this message translates to:
  /// **'{name} onayladığında ikinize ait alan otomatik olarak açılacak.'**
  String requestSentBody(String name);

  /// No description provided for @requestRejected.
  ///
  /// In tr, this message translates to:
  /// **'İstek reddedildi. Kodu kontrol edip tekrar deneyebilirsin.'**
  String get requestRejected;

  /// No description provided for @inviteTitle.
  ///
  /// In tr, this message translates to:
  /// **'Davet Kodu'**
  String get inviteTitle;

  /// No description provided for @inviteBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu kodu partnerinle paylaş. Kodunu girdiğinde onayına bir istek gelecek.'**
  String get inviteBody;

  /// No description provided for @inviteShareText.
  ///
  /// In tr, this message translates to:
  /// **'{name} seni VISAL\'a davet ediyor. İkinize ait bir dünya için uygulamada \"Partnerimin Kodunu Gir\" bölümüne bu kodu yaz: {code}'**
  String inviteShareText(String name, String code);

  /// No description provided for @inviteShareSubject.
  ///
  /// In tr, this message translates to:
  /// **'VISAL davet kodu'**
  String get inviteShareSubject;

  /// No description provided for @signOut.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış yap'**
  String get signOut;

  /// No description provided for @pairGreeting.
  ///
  /// In tr, this message translates to:
  /// **'Merhaba {name},'**
  String pairGreeting(String name);

  /// No description provided for @pairGreetingEmpty.
  ///
  /// In tr, this message translates to:
  /// **'Merhaba,'**
  String get pairGreetingEmpty;

  /// No description provided for @pairHeadline.
  ///
  /// In tr, this message translates to:
  /// **'İkinize ait alanı oluştur.'**
  String get pairHeadline;

  /// No description provided for @pairExplain.
  ///
  /// In tr, this message translates to:
  /// **'VISAL\'da her kullanıcı yalnızca bir partnerle eşleşir. Eşleştiğinizde yalnızca ikinizin erişebildiği özel bir alan oluşur.'**
  String get pairExplain;

  /// No description provided for @createInvite.
  ///
  /// In tr, this message translates to:
  /// **'Davet Kodu Oluştur'**
  String get createInvite;

  /// No description provided for @requestInvalid.
  ///
  /// In tr, this message translates to:
  /// **'Bu istek artık geçerli değil'**
  String get requestInvalid;

  /// No description provided for @back.
  ///
  /// In tr, this message translates to:
  /// **'Geri dön'**
  String get back;

  /// No description provided for @pairRequestMessage.
  ///
  /// In tr, this message translates to:
  /// **'{name} sizinle VISAL\'da eşleşmek istiyor.'**
  String pairRequestMessage(String name);

  /// No description provided for @pairRequestExplain.
  ///
  /// In tr, this message translates to:
  /// **'Kabul ettiğinde yalnızca ikinizin erişebileceği özel alan oluşturulur. Bir kullanıcı yalnızca bir partnerle eşleşebilir.'**
  String get pairRequestExplain;

  /// No description provided for @accept.
  ///
  /// In tr, this message translates to:
  /// **'Kabul Et'**
  String get accept;

  /// No description provided for @reject.
  ///
  /// In tr, this message translates to:
  /// **'Reddet'**
  String get reject;

  /// No description provided for @pairedTitle.
  ///
  /// In tr, this message translates to:
  /// **'Artık burası ikinize ait.'**
  String get pairedTitle;

  /// No description provided for @startExploring.
  ///
  /// In tr, this message translates to:
  /// **'Keşfetmeye başla'**
  String get startExploring;

  /// No description provided for @scanTitle.
  ///
  /// In tr, this message translates to:
  /// **'QR Kodu Tara'**
  String get scanTitle;

  /// No description provided for @scanHint.
  ///
  /// In tr, this message translates to:
  /// **'Partnerinin ekranındaki VISAL QR kodunu çerçeveye hizala.'**
  String get scanHint;

  /// No description provided for @shareCodeSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Kodunu veya QR\'ını partnerinle paylaş.'**
  String get shareCodeSubtitle;

  /// No description provided for @enterPartnerCodeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Partnerimin Kodunu Gir'**
  String get enterPartnerCodeTitle;

  /// No description provided for @enterCodeSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'VISAL-XXXXX kodunu yaz ya da QR\'ı tara.'**
  String get enterCodeSubtitle;

  /// No description provided for @shareCode.
  ///
  /// In tr, this message translates to:
  /// **'Kodu paylaş'**
  String get shareCode;

  /// No description provided for @thisWeek.
  ///
  /// In tr, this message translates to:
  /// **'Bu hafta'**
  String get thisWeek;

  /// No description provided for @messagesShort.
  ///
  /// In tr, this message translates to:
  /// **'mesaj'**
  String get messagesShort;

  /// No description provided for @memoriesShort.
  ///
  /// In tr, this message translates to:
  /// **'anı'**
  String get memoriesShort;

  /// No description provided for @plansShort.
  ///
  /// In tr, this message translates to:
  /// **'plan'**
  String get plansShort;

  /// No description provided for @milestones.
  ///
  /// In tr, this message translates to:
  /// **'Kilometre taşları'**
  String get milestones;

  /// No description provided for @we.
  ///
  /// In tr, this message translates to:
  /// **'Biz'**
  String get we;

  /// No description provided for @addStartDate.
  ///
  /// In tr, this message translates to:
  /// **'Başlangıç tarihinizi ekleyin'**
  String get addStartDate;

  /// No description provided for @yourOwnSpace.
  ///
  /// In tr, this message translates to:
  /// **'İkinize ait bir alan.'**
  String get yourOwnSpace;

  /// No description provided for @daysTogetherShort.
  ///
  /// In tr, this message translates to:
  /// **'gündür birlikte'**
  String get daysTogetherShort;

  /// No description provided for @relationshipSummary.
  ///
  /// In tr, this message translates to:
  /// **'İlişki Özetimiz'**
  String get relationshipSummary;

  /// No description provided for @relationshipSummaryText.
  ///
  /// In tr, this message translates to:
  /// **'Daha derin bağlar, daha güzel anlar. Birlikte büyüyen hikâyeniz her geçen gün daha özel.'**
  String get relationshipSummaryText;

  /// No description provided for @daysTogether.
  ///
  /// In tr, this message translates to:
  /// **'Gündür birlikte'**
  String get daysTogether;

  /// No description provided for @niceMoments.
  ///
  /// In tr, this message translates to:
  /// **'Güzel anı'**
  String get niceMoments;

  /// No description provided for @plansTogether.
  ///
  /// In tr, this message translates to:
  /// **'Birlikte plan'**
  String get plansTogether;

  /// No description provided for @quickAccess.
  ///
  /// In tr, this message translates to:
  /// **'Hızlı Erişim'**
  String get quickAccess;

  /// No description provided for @seeAll.
  ///
  /// In tr, this message translates to:
  /// **'Tümünü Gör'**
  String get seeAll;

  /// No description provided for @chatTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sohbet'**
  String get chatTitle;

  /// No description provided for @chatSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Daha yakın konuşun.'**
  String get chatSubtitle;

  /// No description provided for @memoriesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Anılarımız'**
  String get memoriesTitle;

  /// No description provided for @memoriesSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Güzel anılarınızı biriktirin.'**
  String get memoriesSubtitle;

  /// No description provided for @calendarTitle.
  ///
  /// In tr, this message translates to:
  /// **'Takvim'**
  String get calendarTitle;

  /// No description provided for @calendarSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Özel günlerinizi planlayın.'**
  String get calendarSubtitle;

  /// No description provided for @questionsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sorular'**
  String get questionsTitle;

  /// No description provided for @questionsSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Birbirinizi daha iyi tanıyın.'**
  String get questionsSubtitle;

  /// No description provided for @all.
  ///
  /// In tr, this message translates to:
  /// **'Tümü'**
  String get all;

  /// No description provided for @shareYourAnswer.
  ///
  /// In tr, this message translates to:
  /// **'Cevabını Paylaş'**
  String get shareYourAnswer;

  /// No description provided for @viewAnswers.
  ///
  /// In tr, this message translates to:
  /// **'Cevapları Gör'**
  String get viewAnswers;

  /// No description provided for @answerSent.
  ///
  /// In tr, this message translates to:
  /// **'Cevabın gönderildi'**
  String get answerSent;

  /// No description provided for @questionOfTheDay.
  ///
  /// In tr, this message translates to:
  /// **'Bugünün Sorusu'**
  String get questionOfTheDay;

  /// No description provided for @answersUnlockWhenPartner.
  ///
  /// In tr, this message translates to:
  /// **'{name} cevapladığında cevaplar açılacak.'**
  String answersUnlockWhenPartner(String name);

  /// No description provided for @upcoming.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşan'**
  String get upcoming;

  /// No description provided for @addSpecialDays.
  ///
  /// In tr, this message translates to:
  /// **'Özel günlerinizi ekleyin; burada geri sayım başlasın.'**
  String get addSpecialDays;

  /// No description provided for @howDoYouFeelToday.
  ///
  /// In tr, this message translates to:
  /// **'Bugün nasıl hissediyorsun?'**
  String get howDoYouFeelToday;

  /// No description provided for @todayMood.
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü ruh halin: {durum}'**
  String todayMood(String durum);

  /// No description provided for @memoryCapsule.
  ///
  /// In tr, this message translates to:
  /// **'Anı Kapsülü'**
  String get memoryCapsule;

  /// No description provided for @leaveNoteToFuture.
  ///
  /// In tr, this message translates to:
  /// **'Geleceğe bir not bırak.'**
  String get leaveNoteToFuture;

  /// No description provided for @ourStory.
  ///
  /// In tr, this message translates to:
  /// **'Bizim Hikâyemiz'**
  String get ourStory;

  /// No description provided for @fromFirstMessage.
  ///
  /// In tr, this message translates to:
  /// **'İlk mesajdan bugüne.'**
  String get fromFirstMessage;

  /// No description provided for @moreMemories.
  ///
  /// In tr, this message translates to:
  /// **'+{n} anı daha'**
  String moreMemories(int n);

  /// No description provided for @tasksTitle.
  ///
  /// In tr, this message translates to:
  /// **'Görevler'**
  String get tasksTitle;

  /// No description provided for @goalsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hedefler'**
  String get goalsTitle;

  /// No description provided for @copied.
  ///
  /// In tr, this message translates to:
  /// **'Kopyalandı'**
  String get copied;

  /// No description provided for @deleteForAllTitle.
  ///
  /// In tr, this message translates to:
  /// **'Herkesten silinsin mi?'**
  String get deleteForAllTitle;

  /// No description provided for @deleteForAllBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu mesaj ikiniz için de kaldırılacak.'**
  String get deleteForAllBody;

  /// No description provided for @delete.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get delete;

  /// No description provided for @chatMemoryTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sohbetten bir anı'**
  String get chatMemoryTitle;

  /// No description provided for @addToMemoryTitle.
  ///
  /// In tr, this message translates to:
  /// **'Anıya ekle'**
  String get addToMemoryTitle;

  /// No description provided for @memoryTitleLabel.
  ///
  /// In tr, this message translates to:
  /// **'Anının başlığı'**
  String get memoryTitleLabel;

  /// No description provided for @cancel.
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get cancel;

  /// No description provided for @add.
  ///
  /// In tr, this message translates to:
  /// **'Ekle'**
  String get add;

  /// No description provided for @addedFromChat.
  ///
  /// In tr, this message translates to:
  /// **'Sohbetten eklendi'**
  String get addedFromChat;

  /// No description provided for @addedToMemories.
  ///
  /// In tr, this message translates to:
  /// **'Anılara eklendi ◈'**
  String get addedToMemories;

  /// No description provided for @messageNotFound.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj bulunamadı'**
  String get messageNotFound;

  /// No description provided for @searchMessages.
  ///
  /// In tr, this message translates to:
  /// **'Mesajlarda ara'**
  String get searchMessages;

  /// No description provided for @close.
  ///
  /// In tr, this message translates to:
  /// **'Kapat'**
  String get close;

  /// No description provided for @firstMessageTitle.
  ///
  /// In tr, this message translates to:
  /// **'İlk mesajı sen yaz'**
  String get firstMessageTitle;

  /// No description provided for @searchLoadedOnly.
  ///
  /// In tr, this message translates to:
  /// **'Arama yalnızca yüklenen mesajlarda yapılır.'**
  String get searchLoadedOnly;

  /// No description provided for @firstMessageBody.
  ///
  /// In tr, this message translates to:
  /// **'Burası yalnızca ikinize ait. Sıcak bir \"merhaba\" ile başlayın.'**
  String get firstMessageBody;

  /// No description provided for @yourself.
  ///
  /// In tr, this message translates to:
  /// **'Kendine'**
  String get yourself;

  /// No description provided for @quickMessagesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hızlı mesajlar'**
  String get quickMessagesTitle;

  /// No description provided for @quickMessagesSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Sohbetin altında sevgi kısayollarını göster'**
  String get quickMessagesSubtitle;

  /// No description provided for @typing.
  ///
  /// In tr, this message translates to:
  /// **'yazıyor'**
  String get typing;

  /// No description provided for @thinkingOfYou.
  ///
  /// In tr, this message translates to:
  /// **'{emoji} {name} seni düşünüyor.'**
  String thinkingOfYou(String emoji, String name);

  /// No description provided for @gallery.
  ///
  /// In tr, this message translates to:
  /// **'Galeri'**
  String get gallery;

  /// No description provided for @photo.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf'**
  String get photo;

  /// No description provided for @video.
  ///
  /// In tr, this message translates to:
  /// **'Video'**
  String get video;

  /// No description provided for @file.
  ///
  /// In tr, this message translates to:
  /// **'Dosya'**
  String get file;

  /// No description provided for @micPermission.
  ///
  /// In tr, this message translates to:
  /// **'Sesli mesaj için mikrofon izni gerekli.'**
  String get micPermission;

  /// No description provided for @recordingTooShort.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt çok kısa'**
  String get recordingTooShort;

  /// No description provided for @editMessage.
  ///
  /// In tr, this message translates to:
  /// **'Mesajı düzenle'**
  String get editMessage;

  /// No description provided for @replyToPerson.
  ///
  /// In tr, this message translates to:
  /// **'{name} kişisine yanıt'**
  String replyToPerson(String name);

  /// No description provided for @messageHint.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj yaz'**
  String get messageHint;

  /// No description provided for @search.
  ///
  /// In tr, this message translates to:
  /// **'Ara'**
  String get search;

  /// No description provided for @recording.
  ///
  /// In tr, this message translates to:
  /// **'Kaydediliyor'**
  String get recording;

  /// No description provided for @gifSearch.
  ///
  /// In tr, this message translates to:
  /// **'GIF ara'**
  String get gifSearch;

  /// No description provided for @reply.
  ///
  /// In tr, this message translates to:
  /// **'Yanıtla'**
  String get reply;

  /// No description provided for @copy.
  ///
  /// In tr, this message translates to:
  /// **'Kopyala'**
  String get copy;

  /// No description provided for @edit.
  ///
  /// In tr, this message translates to:
  /// **'Düzenle'**
  String get edit;

  /// No description provided for @pin.
  ///
  /// In tr, this message translates to:
  /// **'Sabitle'**
  String get pin;

  /// No description provided for @unpin.
  ///
  /// In tr, this message translates to:
  /// **'Sabitlemeyi kaldır'**
  String get unpin;

  /// No description provided for @deleteForMe.
  ///
  /// In tr, this message translates to:
  /// **'Benden sil'**
  String get deleteForMe;

  /// No description provided for @deleteForAll.
  ///
  /// In tr, this message translates to:
  /// **'Herkesten sil'**
  String get deleteForAll;

  /// No description provided for @messageDeleted.
  ///
  /// In tr, this message translates to:
  /// **'Bu mesaj silindi'**
  String get messageDeleted;

  /// No description provided for @you.
  ///
  /// In tr, this message translates to:
  /// **'Sen'**
  String get you;

  /// No description provided for @edited.
  ///
  /// In tr, this message translates to:
  /// **'düzenlendi'**
  String get edited;

  /// No description provided for @loveLove.
  ///
  /// In tr, this message translates to:
  /// **'Seni seviyorum'**
  String get loveLove;

  /// No description provided for @loveMiss.
  ///
  /// In tr, this message translates to:
  /// **'Özledim'**
  String get loveMiss;

  /// No description provided for @loveHome.
  ///
  /// In tr, this message translates to:
  /// **'Eve geliyorum'**
  String get loveHome;

  /// No description provided for @loveCoffee.
  ///
  /// In tr, this message translates to:
  /// **'Kahve?'**
  String get loveCoffee;

  /// No description provided for @loveCall.
  ///
  /// In tr, this message translates to:
  /// **'Müsait misin?'**
  String get loveCall;

  /// No description provided for @loveKiss.
  ///
  /// In tr, this message translates to:
  /// **'Öpücük'**
  String get loveKiss;

  /// No description provided for @storyTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Hikâyemiz'**
  String get storyTooltip;

  /// No description provided for @timelineTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Zaman çizelgesi'**
  String get timelineTooltip;

  /// No description provided for @gridTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Izgara'**
  String get gridTooltip;

  /// No description provided for @firstMemoryTitle.
  ///
  /// In tr, this message translates to:
  /// **'İlk anınızı ekleyin'**
  String get firstMemoryTitle;

  /// No description provided for @noMemoryInFilter.
  ///
  /// In tr, this message translates to:
  /// **'Bu filtrede anı yok'**
  String get noMemoryInFilter;

  /// No description provided for @memoriesEmptyBody.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraflar, videolar, bir şarkı ve birkaç satır. Hepsi yalnızca ikinize ait.'**
  String get memoriesEmptyBody;

  /// No description provided for @songLabel.
  ///
  /// In tr, this message translates to:
  /// **'Şarkımız'**
  String get songLabel;

  /// No description provided for @specialDayLabel.
  ///
  /// In tr, this message translates to:
  /// **'Özel gün'**
  String get specialDayLabel;

  /// No description provided for @deleteMemoryTitle.
  ///
  /// In tr, this message translates to:
  /// **'Anı silinsin mi?'**
  String get deleteMemoryTitle;

  /// No description provided for @deleteMemoryBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu anı ve içindeki tüm fotoğraf/videolar ikiniz için de kalıcı olarak silinir.'**
  String get deleteMemoryBody;

  /// No description provided for @memoryNotFound.
  ///
  /// In tr, this message translates to:
  /// **'Anı bulunamadı'**
  String get memoryNotFound;

  /// No description provided for @addedByMe.
  ///
  /// In tr, this message translates to:
  /// **'Sen ekledin'**
  String get addedByMe;

  /// No description provided for @addedByPartner.
  ///
  /// In tr, this message translates to:
  /// **'{name} ekledi'**
  String addedByPartner(String name);

  /// No description provided for @specialChip.
  ///
  /// In tr, this message translates to:
  /// **'✦ Özel gün'**
  String get specialChip;

  /// No description provided for @travelChip.
  ///
  /// In tr, this message translates to:
  /// **'✈ Seyahat'**
  String get travelChip;

  /// No description provided for @listenSong.
  ///
  /// In tr, this message translates to:
  /// **'Bu anının şarkısını dinle'**
  String get listenSong;

  /// No description provided for @invalidSongUrl.
  ///
  /// In tr, this message translates to:
  /// **'Şarkı bağlantısı geçerli bir URL olmalı'**
  String get invalidSongUrl;

  /// No description provided for @newMemory.
  ///
  /// In tr, this message translates to:
  /// **'Yeni anı'**
  String get newMemory;

  /// No description provided for @editMemory.
  ///
  /// In tr, this message translates to:
  /// **'Anıyı Düzenle'**
  String get editMemory;

  /// No description provided for @titleField.
  ///
  /// In tr, this message translates to:
  /// **'Başlık'**
  String get titleField;

  /// No description provided for @descriptionField.
  ///
  /// In tr, this message translates to:
  /// **'Açıklama'**
  String get descriptionField;

  /// No description provided for @dateLabel.
  ///
  /// In tr, this message translates to:
  /// **'Tarih'**
  String get dateLabel;

  /// No description provided for @locationField.
  ///
  /// In tr, this message translates to:
  /// **'Konum'**
  String get locationField;

  /// No description provided for @songUrlField.
  ///
  /// In tr, this message translates to:
  /// **'Şarkı bağlantısı (Spotify, YouTube)'**
  String get songUrlField;

  /// No description provided for @emojiLabel.
  ///
  /// In tr, this message translates to:
  /// **'Emoji'**
  String get emojiLabel;

  /// No description provided for @specialSwitch.
  ///
  /// In tr, this message translates to:
  /// **'Özel gün'**
  String get specialSwitch;

  /// No description provided for @specialSwitchSub.
  ///
  /// In tr, this message translates to:
  /// **'\"Özel Günler\" filtresinde görünür'**
  String get specialSwitchSub;

  /// No description provided for @travelSwitch.
  ///
  /// In tr, this message translates to:
  /// **'Seyahat'**
  String get travelSwitch;

  /// No description provided for @uploading.
  ///
  /// In tr, this message translates to:
  /// **'Yükleniyor %{yuzde}'**
  String uploading(int yuzde);

  /// No description provided for @saveMemory.
  ///
  /// In tr, this message translates to:
  /// **'Anıyı Kaydet'**
  String get saveMemory;

  /// No description provided for @saveChanges.
  ///
  /// In tr, this message translates to:
  /// **'Değişiklikleri Kaydet'**
  String get saveChanges;

  /// No description provided for @photoVideo.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf / Video'**
  String get photoVideo;

  /// No description provided for @addToStory.
  ///
  /// In tr, this message translates to:
  /// **'An ekle'**
  String get addToStory;

  /// No description provided for @storyEmptyTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hikâyenizi yazmaya başlayın'**
  String get storyEmptyTitle;

  /// No description provided for @storyEmptyBody.
  ///
  /// In tr, this message translates to:
  /// **'İlk mesajınız, ilk buluşmanız, ilk tatiliniz… Dönüm noktalarınızı ekleyin.'**
  String get storyEmptyBody;

  /// No description provided for @storyTogether.
  ///
  /// In tr, this message translates to:
  /// **'Birlikte yazdığınız hikâye.'**
  String get storyTogether;

  /// No description provided for @storySince.
  ///
  /// In tr, this message translates to:
  /// **'{tarih} tarihinden bu yana {gun} gün.'**
  String storySince(String tarih, String gun);

  /// No description provided for @addToStoryTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hikâyeye ekle'**
  String get addToStoryTitle;

  /// No description provided for @editMoment.
  ///
  /// In tr, this message translates to:
  /// **'Anı düzenle'**
  String get editMoment;

  /// No description provided for @deleteConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Silinsin mi?'**
  String get deleteConfirm;

  /// No description provided for @noteLabel.
  ///
  /// In tr, this message translates to:
  /// **'Not'**
  String get noteLabel;

  /// No description provided for @photoSelected.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf seçildi'**
  String get photoSelected;

  /// No description provided for @addPhoto.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf ekle'**
  String get addPhoto;

  /// No description provided for @save.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get save;

  /// No description provided for @plansTitle.
  ///
  /// In tr, this message translates to:
  /// **'Planlarımız'**
  String get plansTitle;

  /// No description provided for @weekdaysShort.
  ///
  /// In tr, this message translates to:
  /// **'Pzt|Sal|Çar|Per|Cum|Cmt|Paz'**
  String get weekdaysShort;

  /// No description provided for @today.
  ///
  /// In tr, this message translates to:
  /// **'Bugün'**
  String get today;

  /// No description provided for @addPlanForDay.
  ///
  /// In tr, this message translates to:
  /// **'Bu gün için bir plan ekle'**
  String get addPlanForDay;

  /// No description provided for @allDay.
  ///
  /// In tr, this message translates to:
  /// **'Tüm gün'**
  String get allDay;

  /// No description provided for @taskFilterOpen.
  ///
  /// In tr, this message translates to:
  /// **'Açık'**
  String get taskFilterOpen;

  /// No description provided for @taskFilterMine.
  ///
  /// In tr, this message translates to:
  /// **'Benim'**
  String get taskFilterMine;

  /// No description provided for @taskFilterOurs.
  ///
  /// In tr, this message translates to:
  /// **'İkimiz'**
  String get taskFilterOurs;

  /// No description provided for @taskFilterDone.
  ///
  /// In tr, this message translates to:
  /// **'Tamamlanan'**
  String get taskFilterDone;

  /// No description provided for @noDoneTasks.
  ///
  /// In tr, this message translates to:
  /// **'Henüz tamamlanan yok'**
  String get noDoneTasks;

  /// No description provided for @noTasks.
  ///
  /// In tr, this message translates to:
  /// **'Yapılacak bir şey yok'**
  String get noTasks;

  /// No description provided for @tasksEmptyBody.
  ///
  /// In tr, this message translates to:
  /// **'Birlikte yapacaklarınızı ekleyin ve birbirinize atayın.'**
  String get tasksEmptyBody;

  /// No description provided for @meLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ben'**
  String get meLabel;

  /// No description provided for @bothLabel.
  ///
  /// In tr, this message translates to:
  /// **'İkimiz'**
  String get bothLabel;

  /// No description provided for @newTask.
  ///
  /// In tr, this message translates to:
  /// **'Yeni görev'**
  String get newTask;

  /// No description provided for @editTask.
  ///
  /// In tr, this message translates to:
  /// **'Görevi düzenle'**
  String get editTask;

  /// No description provided for @assignTo.
  ///
  /// In tr, this message translates to:
  /// **'Kime atansın?'**
  String get assignTo;

  /// No description provided for @deleteEventTitle.
  ///
  /// In tr, this message translates to:
  /// **'Etkinlik silinsin mi?'**
  String get deleteEventTitle;

  /// No description provided for @newPlan.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Plan'**
  String get newPlan;

  /// No description provided for @editPlan.
  ///
  /// In tr, this message translates to:
  /// **'Planı Düzenle'**
  String get editPlan;

  /// No description provided for @categoryLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kategori'**
  String get categoryLabel;

  /// No description provided for @timeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Saat'**
  String get timeLabel;

  /// No description provided for @reminderField.
  ///
  /// In tr, this message translates to:
  /// **'Hatırlatma'**
  String get reminderField;

  /// No description provided for @repeatField.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar'**
  String get repeatField;

  /// No description provided for @colorLabel.
  ///
  /// In tr, this message translates to:
  /// **'Renk'**
  String get colorLabel;

  /// No description provided for @remindersInfo.
  ///
  /// In tr, this message translates to:
  /// **'Hatırlatmalar ikinize de bildirim olarak gönderilir.'**
  String get remindersInfo;

  /// No description provided for @catSpecial.
  ///
  /// In tr, this message translates to:
  /// **'Özel Gün'**
  String get catSpecial;

  /// No description provided for @catDate.
  ///
  /// In tr, this message translates to:
  /// **'Randevu'**
  String get catDate;

  /// No description provided for @catActivity.
  ///
  /// In tr, this message translates to:
  /// **'Aktivite'**
  String get catActivity;

  /// No description provided for @catTravel.
  ///
  /// In tr, this message translates to:
  /// **'Seyahat'**
  String get catTravel;

  /// No description provided for @catHome.
  ///
  /// In tr, this message translates to:
  /// **'Ev'**
  String get catHome;

  /// No description provided for @catBirthday.
  ///
  /// In tr, this message translates to:
  /// **'Doğum Günü'**
  String get catBirthday;

  /// No description provided for @catAnniversary.
  ///
  /// In tr, this message translates to:
  /// **'Yıldönümü'**
  String get catAnniversary;

  /// No description provided for @repeatNone.
  ///
  /// In tr, this message translates to:
  /// **'Tekrarlama yok'**
  String get repeatNone;

  /// No description provided for @repeatDaily.
  ///
  /// In tr, this message translates to:
  /// **'Her gün'**
  String get repeatDaily;

  /// No description provided for @repeatWeekly.
  ///
  /// In tr, this message translates to:
  /// **'Her hafta'**
  String get repeatWeekly;

  /// No description provided for @repeatMonthly.
  ///
  /// In tr, this message translates to:
  /// **'Her ay'**
  String get repeatMonthly;

  /// No description provided for @repeatYearly.
  ///
  /// In tr, this message translates to:
  /// **'Her yıl'**
  String get repeatYearly;

  /// No description provided for @reminderNone.
  ///
  /// In tr, this message translates to:
  /// **'Yok'**
  String get reminderNone;

  /// No description provided for @reminderNow.
  ///
  /// In tr, this message translates to:
  /// **'Etkinlik anında'**
  String get reminderNow;

  /// No description provided for @reminder15.
  ///
  /// In tr, this message translates to:
  /// **'15 dakika önce'**
  String get reminder15;

  /// No description provided for @reminder60.
  ///
  /// In tr, this message translates to:
  /// **'1 saat önce'**
  String get reminder60;

  /// No description provided for @reminder1440.
  ///
  /// In tr, this message translates to:
  /// **'1 gün önce'**
  String get reminder1440;

  /// No description provided for @reminder10080.
  ///
  /// In tr, this message translates to:
  /// **'1 hafta önce'**
  String get reminder10080;

  /// No description provided for @goalsEmptyTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ortak hedefleriniz'**
  String get goalsEmptyTitle;

  /// No description provided for @goalsEmptyBody.
  ///
  /// In tr, this message translates to:
  /// **'“Birlikte 100 film”, “Tatil birikimi”, “10 şehir”… İlerlemeyi birlikte izleyin.'**
  String get goalsEmptyBody;

  /// No description provided for @addGoal.
  ///
  /// In tr, this message translates to:
  /// **'Hedef ekle'**
  String get addGoal;

  /// No description provided for @categoriesHeader.
  ///
  /// In tr, this message translates to:
  /// **'Kategoriler'**
  String get categoriesHeader;

  /// No description provided for @historyHeader.
  ///
  /// In tr, this message translates to:
  /// **'Geçmiş sorular'**
  String get historyHeader;

  /// No description provided for @waitingForPartner.
  ///
  /// In tr, this message translates to:
  /// **'{name} bekleniyor'**
  String waitingForPartner(String name);

  /// No description provided for @bothAnsweredLabel.
  ///
  /// In tr, this message translates to:
  /// **'İkiniz de cevapladınız 💞'**
  String get bothAnsweredLabel;

  /// No description provided for @yourAnswerWaiting.
  ///
  /// In tr, this message translates to:
  /// **'Senin cevabın bekleniyor'**
  String get yourAnswerWaiting;

  /// No description provided for @questionNotFound.
  ///
  /// In tr, this message translates to:
  /// **'Soru bulunamadı'**
  String get questionNotFound;

  /// No description provided for @answerHint.
  ///
  /// In tr, this message translates to:
  /// **'İçinden geldiği gibi yaz'**
  String get answerHint;

  /// No description provided for @partnerAnsweredUnlock.
  ///
  /// In tr, this message translates to:
  /// **'{name} cevapladı. Sen de paylaşınca cevaplar açılacak.'**
  String partnerAnsweredUnlock(String name);

  /// No description provided for @answerHiddenUntilPartner.
  ///
  /// In tr, this message translates to:
  /// **'Cevabın, {name} da cevaplayana kadar gizli kalır.'**
  String answerHiddenUntilPartner(String name);

  /// No description provided for @partnerNotAnswered.
  ///
  /// In tr, this message translates to:
  /// **'{name} henüz cevaplamadı. Cevapladığında burada açılacak.'**
  String partnerNotAnswered(String name);

  /// No description provided for @qcatRomantic.
  ///
  /// In tr, this message translates to:
  /// **'Romantik'**
  String get qcatRomantic;

  /// No description provided for @qcatFun.
  ///
  /// In tr, this message translates to:
  /// **'Eğlenceli'**
  String get qcatFun;

  /// No description provided for @qcatPast.
  ///
  /// In tr, this message translates to:
  /// **'Geçmiş'**
  String get qcatPast;

  /// No description provided for @qcatFuture.
  ///
  /// In tr, this message translates to:
  /// **'Gelecek'**
  String get qcatFuture;

  /// No description provided for @qcatDreams.
  ///
  /// In tr, this message translates to:
  /// **'Hayaller'**
  String get qcatDreams;

  /// No description provided for @qcatRelationship.
  ///
  /// In tr, this message translates to:
  /// **'İlişki'**
  String get qcatRelationship;

  /// No description provided for @qcatTravel.
  ///
  /// In tr, this message translates to:
  /// **'Seyahat'**
  String get qcatTravel;

  /// No description provided for @qcatFilm.
  ///
  /// In tr, this message translates to:
  /// **'Film'**
  String get qcatFilm;

  /// No description provided for @qcatMusic.
  ///
  /// In tr, this message translates to:
  /// **'Müzik'**
  String get qcatMusic;

  /// No description provided for @qcatKnow.
  ///
  /// In tr, this message translates to:
  /// **'Birbirimizi ne kadar tanıyoruz?'**
  String get qcatKnow;

  /// No description provided for @opened.
  ///
  /// In tr, this message translates to:
  /// **'Açıldı'**
  String get opened;

  /// No description provided for @opensInDays.
  ///
  /// In tr, this message translates to:
  /// **'{n} gün sonra açılacak'**
  String opensInDays(int n);

  /// No description provided for @opensInHours.
  ///
  /// In tr, this message translates to:
  /// **'{n} saat sonra açılacak'**
  String opensInHours(int n);

  /// No description provided for @opensInMinutes.
  ///
  /// In tr, this message translates to:
  /// **'{n} dakika sonra açılacak'**
  String opensInMinutes(int n);

  /// No description provided for @createCapsule.
  ///
  /// In tr, this message translates to:
  /// **'Kapsül oluştur'**
  String get createCapsule;

  /// No description provided for @capsuleEmptyTitle.
  ///
  /// In tr, this message translates to:
  /// **'Geleceğe bir mektup bırak'**
  String get capsuleEmptyTitle;

  /// No description provided for @capsuleEmptyBody.
  ///
  /// In tr, this message translates to:
  /// **'{name} için bir mesaj, fotoğraf, video ya da ses kaydı kilitle. Seçtiğin gün gelene kadar açılamaz.'**
  String capsuleEmptyBody(String name);

  /// No description provided for @forYouHeader.
  ///
  /// In tr, this message translates to:
  /// **'Sana bırakılanlar'**
  String get forYouHeader;

  /// No description provided for @fromPartner.
  ///
  /// In tr, this message translates to:
  /// **'{name} bıraktı'**
  String fromPartner(String name);

  /// No description provided for @forPartnerHeader.
  ///
  /// In tr, this message translates to:
  /// **'{name} için bıraktıkların'**
  String forPartnerHeader(String name);

  /// No description provided for @youLeft.
  ///
  /// In tr, this message translates to:
  /// **'Sen bıraktın'**
  String get youLeft;

  /// No description provided for @capsuleNotFound.
  ///
  /// In tr, this message translates to:
  /// **'Kapsül bulunamadı'**
  String get capsuleNotFound;

  /// No description provided for @fromYou.
  ///
  /// In tr, this message translates to:
  /// **'Senden'**
  String get fromYou;

  /// No description provided for @fromPartnerLabel.
  ///
  /// In tr, this message translates to:
  /// **'{name}\'den'**
  String fromPartnerLabel(String name);

  /// No description provided for @capsuleFrom.
  ///
  /// In tr, this message translates to:
  /// **'{kimden} bir kapsül'**
  String capsuleFrom(String kimden);

  /// No description provided for @partnerLeftCapsule.
  ///
  /// In tr, this message translates to:
  /// **'{name} sana bir kapsül bıraktı'**
  String partnerLeftCapsule(String name);

  /// No description provided for @lockedUntil.
  ///
  /// In tr, this message translates to:
  /// **'Kilitli · {tarih} açılacak'**
  String lockedUntil(String tarih);

  /// No description provided for @lockedOn.
  ///
  /// In tr, this message translates to:
  /// **'{tarih} tarihinde kilitlendi'**
  String lockedOn(String tarih);

  /// No description provided for @contentNotFound.
  ///
  /// In tr, this message translates to:
  /// **'İçerik bulunamadı'**
  String get contentNotFound;

  /// No description provided for @willNotifyYou.
  ///
  /// In tr, this message translates to:
  /// **'Zamanı geldiğinde sana haber vereceğiz.'**
  String get willNotifyYou;

  /// No description provided for @dayUnit.
  ///
  /// In tr, this message translates to:
  /// **'gün'**
  String get dayUnit;

  /// No description provided for @hourUnit.
  ///
  /// In tr, this message translates to:
  /// **'saat'**
  String get hourUnit;

  /// No description provided for @minuteUnit.
  ///
  /// In tr, this message translates to:
  /// **'dakika'**
  String get minuteUnit;

  /// No description provided for @secondUnit.
  ///
  /// In tr, this message translates to:
  /// **'saniye'**
  String get secondUnit;

  /// No description provided for @capsuleNeedsContent.
  ///
  /// In tr, this message translates to:
  /// **'Kapsüle bir mesaj ya da medya ekleyin.'**
  String get capsuleNeedsContent;

  /// No description provided for @openTimeFuture.
  ///
  /// In tr, this message translates to:
  /// **'Açılma zamanı gelecekte olmalı.'**
  String get openTimeFuture;

  /// No description provided for @lockConfirmTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kapsül kilitlensin mi?'**
  String get lockConfirmTitle;

  /// No description provided for @lockConfirmBody.
  ///
  /// In tr, this message translates to:
  /// **'Kilitlendikten sonra içerik değiştirilemez ve {tarih} tarihinden önce açılamaz.'**
  String lockConfirmBody(String tarih);

  /// No description provided for @lockConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Kilitle'**
  String get lockConfirm;

  /// No description provided for @capsuleLocked.
  ///
  /// In tr, this message translates to:
  /// **'Kapsül kilitlendi 🔒'**
  String get capsuleLocked;

  /// No description provided for @newCapsule.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Kapsül'**
  String get newCapsule;

  /// No description provided for @toWhom.
  ///
  /// In tr, this message translates to:
  /// **'Kime'**
  String get toWhom;

  /// No description provided for @openDateLabel.
  ///
  /// In tr, this message translates to:
  /// **'Açılma tarihi'**
  String get openDateLabel;

  /// No description provided for @capsuleTitleField.
  ///
  /// In tr, this message translates to:
  /// **'Başlık (kilitliyken görünür)'**
  String get capsuleTitleField;

  /// No description provided for @capsuleTitleHint.
  ///
  /// In tr, this message translates to:
  /// **'Yıldönümümüz için'**
  String get capsuleTitleHint;

  /// No description provided for @messageLabel.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj'**
  String get messageLabel;

  /// No description provided for @stopLabel.
  ///
  /// In tr, this message translates to:
  /// **'Durdur'**
  String get stopLabel;

  /// No description provided for @voiceLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ses'**
  String get voiceLabel;

  /// No description provided for @lockCapsule.
  ///
  /// In tr, this message translates to:
  /// **'Kapsülü Kilitle'**
  String get lockCapsule;

  /// No description provided for @pickCoverPhoto.
  ///
  /// In tr, this message translates to:
  /// **'Kapak fotoğrafı seç'**
  String get pickCoverPhoto;

  /// No description provided for @useDefaultCover.
  ///
  /// In tr, this message translates to:
  /// **'Varsayılan görsele dön'**
  String get useDefaultCover;

  /// No description provided for @coverUploading.
  ///
  /// In tr, this message translates to:
  /// **'Kapak fotoğrafı yükleniyor'**
  String get coverUploading;

  /// No description provided for @pickFromGallery.
  ///
  /// In tr, this message translates to:
  /// **'Galeriden seç'**
  String get pickFromGallery;

  /// No description provided for @takePhoto.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf çek'**
  String get takePhoto;

  /// No description provided for @editProfileTitle.
  ///
  /// In tr, this message translates to:
  /// **'Profili Düzenle'**
  String get editProfileTitle;

  /// No description provided for @birthdayLabel.
  ///
  /// In tr, this message translates to:
  /// **'Doğum günü'**
  String get birthdayLabel;

  /// No description provided for @profileTitle.
  ///
  /// In tr, this message translates to:
  /// **'Profil'**
  String get profileTitle;

  /// No description provided for @yourPartner.
  ///
  /// In tr, this message translates to:
  /// **'Partnerin'**
  String get yourPartner;

  /// No description provided for @relationshipStartLabel.
  ///
  /// In tr, this message translates to:
  /// **'İlişki başlangıcı'**
  String get relationshipStartLabel;

  /// No description provided for @anniversaryLabel.
  ///
  /// In tr, this message translates to:
  /// **'Yıldönümü'**
  String get anniversaryLabel;

  /// No description provided for @yourBirthday.
  ///
  /// In tr, this message translates to:
  /// **'Doğum günün'**
  String get yourBirthday;

  /// No description provided for @partnerBirthday.
  ///
  /// In tr, this message translates to:
  /// **'{name} doğum günü'**
  String partnerBirthday(String name);

  /// No description provided for @addLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ekle'**
  String get addLabel;

  /// No description provided for @selectStartDate.
  ///
  /// In tr, this message translates to:
  /// **'Başlangıç tarihini seçin'**
  String get selectStartDate;

  /// No description provided for @relationshipTitle.
  ///
  /// In tr, this message translates to:
  /// **'İlişkimiz'**
  String get relationshipTitle;

  /// No description provided for @relationshipExplain.
  ///
  /// In tr, this message translates to:
  /// **'Gün sayacı ve yıldönümü hatırlatmaları bu tarihlere göre hesaplanır. İkiniz de düzenleyebilirsiniz.'**
  String get relationshipExplain;

  /// No description provided for @relationshipStartDateLabel.
  ///
  /// In tr, this message translates to:
  /// **'İlişki başlangıç tarihi'**
  String get relationshipStartDateLabel;

  /// No description provided for @daysTogetherLong.
  ///
  /// In tr, this message translates to:
  /// **'{n} gündür birlikte'**
  String daysTogetherLong(String n);

  /// No description provided for @anniversaryOptional.
  ///
  /// In tr, this message translates to:
  /// **'Yıldönümü (farklıysa, ör. evlilik)'**
  String get anniversaryOptional;

  /// No description provided for @homeCoverPhoto.
  ///
  /// In tr, this message translates to:
  /// **'Ana ekran kapak fotoğrafı'**
  String get homeCoverPhoto;

  /// No description provided for @settingsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get settingsTitle;

  /// No description provided for @notificationsLabel.
  ///
  /// In tr, this message translates to:
  /// **'Bildirimler'**
  String get notificationsLabel;

  /// No description provided for @privacyLabel.
  ///
  /// In tr, this message translates to:
  /// **'Gizlilik'**
  String get privacyLabel;

  /// No description provided for @themeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Tema'**
  String get themeLabel;

  /// No description provided for @appLockLabel.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama kilidi'**
  String get appLockLabel;

  /// No description provided for @partnerManagement.
  ///
  /// In tr, this message translates to:
  /// **'Partner yönetimi'**
  String get partnerManagement;

  /// No description provided for @accountLabel.
  ///
  /// In tr, this message translates to:
  /// **'Hesap'**
  String get accountLabel;

  /// No description provided for @feedbackTitle.
  ///
  /// In tr, this message translates to:
  /// **'Geri bildirim'**
  String get feedbackTitle;

  /// No description provided for @feedbackSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Beta hakkında ne düşünüyorsun?'**
  String get feedbackSubtitle;

  /// No description provided for @updatesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Güncellemeler'**
  String get updatesTitle;

  /// No description provided for @e2eeKeysTitle.
  ///
  /// In tr, this message translates to:
  /// **'Şifreleme anahtarları'**
  String get e2eeKeysTitle;

  /// No description provided for @e2eeKeysSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Uçtan uca şifreleme için anahtar paylaşımı'**
  String get e2eeKeysSubtitle;

  /// No description provided for @signOutConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış yapılsın mı?'**
  String get signOutConfirm;

  /// No description provided for @appTagline.
  ///
  /// In tr, this message translates to:
  /// **'VISAL · İkinize ait bir dünya.'**
  String get appTagline;

  /// No description provided for @emailOpenFailed.
  ///
  /// In tr, this message translates to:
  /// **'E-posta uygulaması açılamadı. Bize admin@rslaltnpnr.com.tr adresinden yazabilirsin.'**
  String get emailOpenFailed;

  /// No description provided for @themeSystem.
  ///
  /// In tr, this message translates to:
  /// **'Sistem'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In tr, this message translates to:
  /// **'Açık'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In tr, this message translates to:
  /// **'Koyu'**
  String get themeDark;

  /// No description provided for @onLabel.
  ///
  /// In tr, this message translates to:
  /// **'Açık'**
  String get onLabel;

  /// No description provided for @offLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kapalı'**
  String get offLabel;

  /// No description provided for @lightThemeSub.
  ///
  /// In tr, this message translates to:
  /// **'Fildişi ve gül tonları'**
  String get lightThemeSub;

  /// No description provided for @darkThemeSub.
  ///
  /// In tr, this message translates to:
  /// **'Gece mürdümü'**
  String get darkThemeSub;

  /// No description provided for @systemThemeSub.
  ///
  /// In tr, this message translates to:
  /// **'Cihaz ayarını izle'**
  String get systemThemeSub;

  /// No description provided for @onlineStatus.
  ///
  /// In tr, this message translates to:
  /// **'Çevrimiçi durumu'**
  String get onlineStatus;

  /// No description provided for @onlineStatusSub.
  ///
  /// In tr, this message translates to:
  /// **'Partnerin çevrimiçi olduğunu görebilir'**
  String get onlineStatusSub;

  /// No description provided for @lastSeen.
  ///
  /// In tr, this message translates to:
  /// **'Son görülme'**
  String get lastSeen;

  /// No description provided for @readReceipts.
  ///
  /// In tr, this message translates to:
  /// **'Okundu bilgisi'**
  String get readReceipts;

  /// No description provided for @readReceiptsSub.
  ///
  /// In tr, this message translates to:
  /// **'Kapatırsan partnerinin okundu bilgisini de göremezsin'**
  String get readReceiptsSub;

  /// No description provided for @moodVisibility.
  ///
  /// In tr, this message translates to:
  /// **'Ruh hali görünürlüğü'**
  String get moodVisibility;

  /// No description provided for @notifContent.
  ///
  /// In tr, this message translates to:
  /// **'Bildirim içeriği'**
  String get notifContent;

  /// No description provided for @notifNormal.
  ///
  /// In tr, this message translates to:
  /// **'Normal'**
  String get notifNormal;

  /// No description provided for @notifNormalOrnek.
  ///
  /// In tr, this message translates to:
  /// **'\"Selin: Seni özledim 🥺\"'**
  String get notifNormalOrnek;

  /// No description provided for @notifHidden.
  ///
  /// In tr, this message translates to:
  /// **'Gizli'**
  String get notifHidden;

  /// No description provided for @notifHiddenOrnek.
  ///
  /// In tr, this message translates to:
  /// **'\"VISAL - Yeni mesaj\"'**
  String get notifHiddenOrnek;

  /// No description provided for @privacyExplain.
  ///
  /// In tr, this message translates to:
  /// **'Tüm verileriniz yalnızca siz ve partneriniz tarafından erişilebilir; güvenlik kuralları üçüncü kişilerin erişimini sunucu tarafında engeller.'**
  String get privacyExplain;

  /// No description provided for @notifOff.
  ///
  /// In tr, this message translates to:
  /// **'Bildirimler kapalı'**
  String get notifOff;

  /// No description provided for @notifOffBody.
  ///
  /// In tr, this message translates to:
  /// **'Partnerinden gelen mesajları kaçırmamak için bildirim iznini aç.'**
  String get notifOffBody;

  /// No description provided for @allowButton.
  ///
  /// In tr, this message translates to:
  /// **'İzin ver'**
  String get allowButton;

  /// No description provided for @newMessage.
  ///
  /// In tr, this message translates to:
  /// **'Yeni mesaj'**
  String get newMessage;

  /// No description provided for @partnerThinking.
  ///
  /// In tr, this message translates to:
  /// **'Partner seni düşünüyor'**
  String get partnerThinking;

  /// No description provided for @capsuleOpened.
  ///
  /// In tr, this message translates to:
  /// **'Kapsül açıldı'**
  String get capsuleOpened;

  /// No description provided for @upcomingSpecial.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşan özel gün ve hatırlatmalar'**
  String get upcomingSpecial;

  /// No description provided for @dailyQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Günün sorusu'**
  String get dailyQuestion;

  /// No description provided for @changePassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifreyi değiştir'**
  String get changePassword;

  /// No description provided for @downloadData.
  ///
  /// In tr, this message translates to:
  /// **'Verileri indir'**
  String get downloadData;

  /// No description provided for @downloadDataSub.
  ///
  /// In tr, this message translates to:
  /// **'Profilin, mesajlar, anılar ve planların JSON kopyası'**
  String get downloadDataSub;

  /// No description provided for @deleteAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesabı sil'**
  String get deleteAccount;

  /// No description provided for @deleteAccountSub.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın ve ortak alanınız kalıcı olarak silinir'**
  String get deleteAccountSub;

  /// No description provided for @deleteConfirmTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın kalıcı olarak silinsin mi?'**
  String get deleteConfirmTitle;

  /// No description provided for @deleteConfirmBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu işlem geri alınamaz. Hesabın, eşleşmen ve ortak alanınızdaki tüm mesaj, anı, plan ve dosyalar silinir.'**
  String get deleteConfirmBody;

  /// No description provided for @deleteConfirmHint.
  ///
  /// In tr, this message translates to:
  /// **'Onaylamak için SİL yaz'**
  String get deleteConfirmHint;

  /// No description provided for @passwordUpdated.
  ///
  /// In tr, this message translates to:
  /// **'Şifren güncellendi'**
  String get passwordUpdated;

  /// No description provided for @currentPassword.
  ///
  /// In tr, this message translates to:
  /// **'Mevcut şifre'**
  String get currentPassword;

  /// No description provided for @dataExportSubject.
  ///
  /// In tr, this message translates to:
  /// **'VISAL verilerim'**
  String get dataExportSubject;

  /// No description provided for @appLockTitle.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama Kilidi'**
  String get appLockTitle;

  /// No description provided for @faceIdLabel.
  ///
  /// In tr, this message translates to:
  /// **'Face ID'**
  String get faceIdLabel;

  /// No description provided for @fingerprintLabel.
  ///
  /// In tr, this message translates to:
  /// **'Parmak izi'**
  String get fingerprintLabel;

  /// No description provided for @biometricLabel.
  ///
  /// In tr, this message translates to:
  /// **'Biyometrik'**
  String get biometricLabel;

  /// No description provided for @pinLock.
  ///
  /// In tr, this message translates to:
  /// **'PIN ile kilitle'**
  String get pinLock;

  /// No description provided for @pinLockSub.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama açılırken 4 haneli PIN iste'**
  String get pinLockSub;

  /// No description provided for @openWithBio.
  ///
  /// In tr, this message translates to:
  /// **'{label} ile aç'**
  String openWithBio(String label);

  /// No description provided for @verifyFailed.
  ///
  /// In tr, this message translates to:
  /// **'Doğrulama başarısız'**
  String get verifyFailed;

  /// No description provided for @changePin.
  ///
  /// In tr, this message translates to:
  /// **'PIN\'i değiştir'**
  String get changePin;

  /// No description provided for @autoLock.
  ///
  /// In tr, this message translates to:
  /// **'Otomatik kilit'**
  String get autoLock;

  /// No description provided for @immediately.
  ///
  /// In tr, this message translates to:
  /// **'Hemen'**
  String get immediately;

  /// No description provided for @after30.
  ///
  /// In tr, this message translates to:
  /// **'30 saniye sonra'**
  String get after30;

  /// No description provided for @after5min.
  ///
  /// In tr, this message translates to:
  /// **'5 dakika sonra'**
  String get after5min;

  /// No description provided for @setNewPin.
  ///
  /// In tr, this message translates to:
  /// **'Yeni PIN belirle'**
  String get setNewPin;

  /// No description provided for @reenterPin.
  ///
  /// In tr, this message translates to:
  /// **'PIN\'i tekrar gir'**
  String get reenterPin;

  /// No description provided for @pinsDontMatch.
  ///
  /// In tr, this message translates to:
  /// **'PIN\'ler eşleşmedi, baştan dene'**
  String get pinsDontMatch;

  /// No description provided for @choose4Pin.
  ///
  /// In tr, this message translates to:
  /// **'4 haneli bir PIN seç'**
  String get choose4Pin;

  /// No description provided for @appLocked.
  ///
  /// In tr, this message translates to:
  /// **'VISAL kilitli'**
  String get appLocked;

  /// No description provided for @tooManyAttempts.
  ///
  /// In tr, this message translates to:
  /// **'Çok fazla hatalı deneme. Biraz bekleyin.'**
  String get tooManyAttempts;

  /// No description provided for @wrongPin.
  ///
  /// In tr, this message translates to:
  /// **'PIN hatalı, tekrar deneyin'**
  String get wrongPin;

  /// No description provided for @enterPin.
  ///
  /// In tr, this message translates to:
  /// **'Devam etmek için PIN\'inizi girin'**
  String get enterPin;

  /// No description provided for @endPairingTitle.
  ///
  /// In tr, this message translates to:
  /// **'Eşleşme sonlandırılsın mı?'**
  String get endPairingTitle;

  /// No description provided for @endPairingBody.
  ///
  /// In tr, this message translates to:
  /// **'{name} ile ortak alanınız kapatılır. Sohbet, anılar ve planlar ikiniz için de erişilemez olur ve 30 gün sonra kalıcı olarak silinir.'**
  String endPairingBody(String name);

  /// No description provided for @endPairingConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Eşleşmeyi bitir'**
  String get endPairingConfirm;

  /// No description provided for @partnerManagementTitle.
  ///
  /// In tr, this message translates to:
  /// **'Partner Yönetimi'**
  String get partnerManagementTitle;

  /// No description provided for @togetherSince.
  ///
  /// In tr, this message translates to:
  /// **'{tarih} tarihinden beri VISAL\'da'**
  String togetherSince(String tarih);

  /// No description provided for @partnerExplain.
  ///
  /// In tr, this message translates to:
  /// **'VISAL\'da her kullanıcı aynı anda yalnızca bir partnerle eşleşebilir. Eşleşmeyi bitirirsen yeni bir davet koduyla tekrar eşleşebilirsin.'**
  String get partnerExplain;

  /// No description provided for @endPairingButton.
  ///
  /// In tr, this message translates to:
  /// **'Eşleşmeyi sonlandır'**
  String get endPairingButton;

  /// No description provided for @updateButton.
  ///
  /// In tr, this message translates to:
  /// **'Güncelle'**
  String get updateButton;

  /// No description provided for @noNotificationsYet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz bildirim yok'**
  String get noNotificationsYet;

  /// No description provided for @notificationsEmptyBody.
  ///
  /// In tr, this message translates to:
  /// **'Yeni anılar, açılan kapsüller ve yaklaşan özel günler burada görünür.'**
  String get notificationsEmptyBody;

  /// No description provided for @errorTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bir sorun oluştu'**
  String get errorTitle;

  /// No description provided for @retry.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar dene'**
  String get retry;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In tr, this message translates to:
  /// **'E-postanı doğrula'**
  String get verifyEmailTitle;

  /// No description provided for @verifyEmailBody.
  ///
  /// In tr, this message translates to:
  /// **'{email} adresine bir doğrulama bağlantısı gönderdik. Bağlantıya dokunduktan sonra giriş yapabilirsin.'**
  String verifyEmailBody(String email);

  /// No description provided for @updateReadyTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni sürüm hazır · build {n}'**
  String updateReadyTitle(int n);

  /// No description provided for @later.
  ///
  /// In tr, this message translates to:
  /// **'Sonra'**
  String get later;

  /// No description provided for @downloadMb.
  ///
  /// In tr, this message translates to:
  /// **'İndir ({mb} MB)'**
  String downloadMb(int mb);

  /// No description provided for @downloadFailed.
  ///
  /// In tr, this message translates to:
  /// **'İndirme sayfası açılamadı.'**
  String get downloadFailed;

  /// No description provided for @okButton.
  ///
  /// In tr, this message translates to:
  /// **'Tamam'**
  String get okButton;

  /// No description provided for @errInvalidCredentials.
  ///
  /// In tr, this message translates to:
  /// **'E-posta veya şifre hatalı.'**
  String get errInvalidCredentials;

  /// No description provided for @errEmailNotConfirmed.
  ///
  /// In tr, this message translates to:
  /// **'E-posta adresin henüz doğrulanmadı. Gelen kutundaki bağlantıya dokun.'**
  String get errEmailNotConfirmed;

  /// No description provided for @errUserExists.
  ///
  /// In tr, this message translates to:
  /// **'Bu e-posta ile zaten bir hesap var.'**
  String get errUserExists;

  /// No description provided for @errWeakPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifre çok zayıf.'**
  String get errWeakPassword;

  /// No description provided for @errRateLimit.
  ///
  /// In tr, this message translates to:
  /// **'Çok fazla deneme yapıldı. Lütfen biraz sonra tekrar deneyin.'**
  String get errRateLimit;

  /// No description provided for @errSamePassword.
  ///
  /// In tr, this message translates to:
  /// **'Yeni şifre eskisiyle aynı olamaz.'**
  String get errSamePassword;

  /// No description provided for @errCancelled.
  ///
  /// In tr, this message translates to:
  /// **'İşlem iptal edildi.'**
  String get errCancelled;

  /// No description provided for @errNetwork.
  ///
  /// In tr, this message translates to:
  /// **'İnternet bağlantınızı kontrol edin.'**
  String get errNetwork;

  /// No description provided for @errGeneric.
  ///
  /// In tr, this message translates to:
  /// **'Beklenmeyen bir hata oluştu. Tekrar deneyin.'**
  String get errGeneric;

  /// No description provided for @errFileTooLarge.
  ///
  /// In tr, this message translates to:
  /// **'Dosya çok büyük.'**
  String get errFileTooLarge;

  /// No description provided for @errUploadFailed.
  ///
  /// In tr, this message translates to:
  /// **'Dosya yüklenemedi. Tekrar deneyin.'**
  String get errUploadFailed;

  /// No description provided for @errMediaPermission.
  ///
  /// In tr, this message translates to:
  /// **'Medya izni alınamadı.'**
  String get errMediaPermission;

  /// No description provided for @errEncryptionKey.
  ///
  /// In tr, this message translates to:
  /// **'Şifreleme anahtarı bulunamadı.'**
  String get errEncryptionKey;

  /// No description provided for @errDownload.
  ///
  /// In tr, this message translates to:
  /// **'Medya indirilemedi.'**
  String get errDownload;

  /// No description provided for @errAlreadyExists.
  ///
  /// In tr, this message translates to:
  /// **'Bu kayıt zaten mevcut.'**
  String get errAlreadyExists;

  /// No description provided for @errOperationFailed.
  ///
  /// In tr, this message translates to:
  /// **'İşlem tamamlanamadı. Tekrar deneyin.'**
  String get errOperationFailed;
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
      <String>['en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
