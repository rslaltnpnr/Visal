// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Visal';

  @override
  String get welcomeTagline => 'Sadece ikiniz için tasarlandı.';

  @override
  String get start => 'Başlayalım';

  @override
  String get loginTitle => 'Tekrar hoş geldin';

  @override
  String get loginSubtitle => 'İkinize ait dünyaya giriş yapın.';

  @override
  String get email => 'E-posta';

  @override
  String get password => 'Şifre';

  @override
  String get forgotPassword => 'Şifremi unuttum';

  @override
  String get signIn => 'Giriş Yap';

  @override
  String get noAccount => 'Hesabın yok mu?';

  @override
  String get createAccount => 'Hesap oluştur';

  @override
  String get skip => 'Atla';

  @override
  String get continueLabel => 'Devam';

  @override
  String get haveAccount => 'Zaten hesabım var';

  @override
  String get onboardTitle1 => 'Sadece ikiniz.';

  @override
  String get onboardText1 =>
      'Başka kullanıcılar, takipçiler veya keşfet yok. VISAL yalnızca size ait.';

  @override
  String get onboardTitle2 => 'Anılarınız bir arada.';

  @override
  String get onboardText2 =>
      'Fotoğraflarınızı, özel günlerinizi ve birlikte yaşadığınız anları saklayın.';

  @override
  String get onboardTitle3 => 'Daha yakın.';

  @override
  String get onboardText3 =>
      'Sohbet edin, günlük soruları cevaplayın ve ilişkinizin küçük anlarını paylaşın.';

  @override
  String get onboardTitle4 => 'Mahremiyet önce gelir.';

  @override
  String get onboardText4 => 'VISAL iki kişinin özel alanı olarak tasarlandı.';

  @override
  String get registerSubtitle => 'Birkaç adımda ikinize ait alanı kurun.';

  @override
  String get nameLabel => 'Adın';

  @override
  String get betaCodeLabel => 'Beta davet kodu';

  @override
  String get betaCodeHint => 'Beta davet kodunu gir';

  @override
  String get passwordRepeat => 'Şifre (tekrar)';

  @override
  String get passwordsDontMatch => 'Şifreler eşleşmiyor';

  @override
  String get registerTerms =>
      'Hesap oluşturarak Kullanım Koşulları ve Gizlilik Politikası\'nı kabul etmiş olursunuz. Verileriniz yalnızca siz ve partneriniz tarafından görülebilir.';

  @override
  String get alreadyHaveAccount => 'Zaten hesabın var mı?';

  @override
  String get betaInfoWhat => 'Beta davet kodu nedir?';

  @override
  String get betaInfoBody =>
      'Visal şu an kapalı beta aşamasında. Kodun olmadan hesap açılamaz.\n\n· Her kod bir çift içindir: sen ve partnerin aynı kodu kullanıp iki hesap açabilirsiniz.\n· Kod, uygulamayı geliştiren kişiden (admin@rslaltnpnr.com.tr) ya da seni davet eden çiftten gelir.\n· Kurulum: APK dosyasını indirip kurun, ardından kodu ve e-postanla kayıt olun.\n· Sorun ya da öneri için: Visal sayfasındaki beta formu veya admin@rslaltnpnr.com.tr.';

  @override
  String get forgotTitle => 'Şifreni sıfırla';

  @override
  String get forgotSubtitle =>
      'E-posta adresine bir sıfırlama bağlantısı göndereceğiz.';

  @override
  String get linkSent => 'Bağlantı gönderildi';

  @override
  String linkSentBody(String email) {
    return '$email adresine gelen bağlantı ile yeni şifreni belirleyebilirsin.';
  }

  @override
  String get backToLogin => 'Girişe dön';

  @override
  String get sendLink => 'Bağlantı Gönder';

  @override
  String get newPasswordTitle => 'Yeni şifre';

  @override
  String get newPasswordSubtitle => 'Hesabın için yeni bir şifre belirle.';

  @override
  String get newPassword => 'Yeni şifre';

  @override
  String get newPasswordRepeat => 'Yeni şifre (tekrar)';

  @override
  String get savePassword => 'Şifreyi Kaydet';

  @override
  String get passwordSaved => 'Yeni şifren kaydedildi.';

  @override
  String get partner => 'Partnerin';

  @override
  String get pairingCodeTitle => 'Partnerimin Kodu';

  @override
  String get invalidCodeFormat => 'Kod VISAL-XXXXX biçiminde olmalı';

  @override
  String get enterPartnerCode => 'Partnerinin paylaştığı kodu gir.';

  @override
  String get requestSent => 'İsteğin gönderildi';

  @override
  String requestSentBody(String name) {
    return '$name onayladığında ikinize ait alan otomatik olarak açılacak.';
  }

  @override
  String get requestRejected =>
      'İstek reddedildi. Kodu kontrol edip tekrar deneyebilirsin.';

  @override
  String get inviteTitle => 'Davet Kodu';

  @override
  String get inviteBody =>
      'Bu kodu partnerinle paylaş. Kodunu girdiğinde onayına bir istek gelecek.';

  @override
  String inviteShareText(String name, String code) {
    return '$name seni VISAL\'a davet ediyor. İkinize ait bir dünya için uygulamada \"Partnerimin Kodunu Gir\" bölümüne bu kodu yaz: $code';
  }

  @override
  String get inviteShareSubject => 'VISAL davet kodu';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String pairGreeting(String name) {
    return 'Merhaba $name,';
  }

  @override
  String get pairGreetingEmpty => 'Merhaba,';

  @override
  String get pairHeadline => 'İkinize ait alanı oluştur.';

  @override
  String get pairExplain =>
      'VISAL\'da her kullanıcı yalnızca bir partnerle eşleşir. Eşleştiğinizde yalnızca ikinizin erişebildiği özel bir alan oluşur.';

  @override
  String get createInvite => 'Davet Kodu Oluştur';

  @override
  String get requestInvalid => 'Bu istek artık geçerli değil';

  @override
  String get back => 'Geri dön';

  @override
  String pairRequestMessage(String name) {
    return '$name sizinle VISAL\'da eşleşmek istiyor.';
  }

  @override
  String get pairRequestExplain =>
      'Kabul ettiğinde yalnızca ikinizin erişebileceği özel alan oluşturulur. Bir kullanıcı yalnızca bir partnerle eşleşebilir.';

  @override
  String get accept => 'Kabul Et';

  @override
  String get reject => 'Reddet';

  @override
  String get pairedTitle => 'Artık burası ikinize ait.';

  @override
  String get startExploring => 'Keşfetmeye başla';

  @override
  String get scanTitle => 'QR Kodu Tara';

  @override
  String get scanHint =>
      'Partnerinin ekranındaki VISAL QR kodunu çerçeveye hizala.';

  @override
  String get shareCodeSubtitle => 'Kodunu veya QR\'ını partnerinle paylaş.';

  @override
  String get enterPartnerCodeTitle => 'Partnerimin Kodunu Gir';

  @override
  String get enterCodeSubtitle => 'VISAL-XXXXX kodunu yaz ya da QR\'ı tara.';

  @override
  String get shareCode => 'Kodu paylaş';

  @override
  String get thisWeek => 'Bu hafta';

  @override
  String get messagesShort => 'mesaj';

  @override
  String get memoriesShort => 'anı';

  @override
  String get plansShort => 'plan';

  @override
  String get milestones => 'Kilometre taşları';

  @override
  String get we => 'Biz';

  @override
  String get addStartDate => 'Başlangıç tarihinizi ekleyin';

  @override
  String get yourOwnSpace => 'İkinize ait bir alan.';

  @override
  String get daysTogetherShort => 'gündür birlikte';

  @override
  String get relationshipSummary => 'İlişki Özetimiz';

  @override
  String get relationshipSummaryText =>
      'Daha derin bağlar, daha güzel anlar. Birlikte büyüyen hikâyeniz her geçen gün daha özel.';

  @override
  String get daysTogether => 'Gündür birlikte';

  @override
  String get niceMoments => 'Güzel anı';

  @override
  String get plansTogether => 'Birlikte plan';

  @override
  String get quickAccess => 'Hızlı Erişim';

  @override
  String get seeAll => 'Tümünü Gör';

  @override
  String get chatTitle => 'Sohbet';

  @override
  String get chatSubtitle => 'Daha yakın konuşun.';

  @override
  String get memoriesTitle => 'Anılarımız';

  @override
  String get memoriesSubtitle => 'Güzel anılarınızı biriktirin.';

  @override
  String get calendarTitle => 'Takvim';

  @override
  String get calendarSubtitle => 'Özel günlerinizi planlayın.';

  @override
  String get questionsTitle => 'Sorular';

  @override
  String get questionsSubtitle => 'Birbirinizi daha iyi tanıyın.';

  @override
  String get all => 'Tümü';

  @override
  String get shareYourAnswer => 'Cevabını Paylaş';

  @override
  String get viewAnswers => 'Cevapları Gör';

  @override
  String get answerSent => 'Cevabın gönderildi';

  @override
  String get questionOfTheDay => 'Bugünün Sorusu';

  @override
  String answersUnlockWhenPartner(String name) {
    return '$name cevapladığında cevaplar açılacak.';
  }

  @override
  String get upcoming => 'Yaklaşan';

  @override
  String get addSpecialDays =>
      'Özel günlerinizi ekleyin; burada geri sayım başlasın.';

  @override
  String get howDoYouFeelToday => 'Bugün nasıl hissediyorsun?';

  @override
  String todayMood(String durum) {
    return 'Bugünkü ruh halin: $durum';
  }

  @override
  String get memoryCapsule => 'Anı Kapsülü';

  @override
  String get leaveNoteToFuture => 'Geleceğe bir not bırak.';

  @override
  String get ourStory => 'Bizim Hikâyemiz';

  @override
  String get fromFirstMessage => 'İlk mesajdan bugüne.';

  @override
  String moreMemories(int n) {
    return '+$n anı daha';
  }

  @override
  String get tasksTitle => 'Görevler';

  @override
  String get goalsTitle => 'Hedefler';

  @override
  String get copied => 'Kopyalandı';

  @override
  String get deleteForAllTitle => 'Herkesten silinsin mi?';

  @override
  String get deleteForAllBody => 'Bu mesaj ikiniz için de kaldırılacak.';

  @override
  String get delete => 'Sil';

  @override
  String get chatMemoryTitle => 'Sohbetten bir anı';

  @override
  String get addToMemoryTitle => 'Anıya ekle';

  @override
  String get memoryTitleLabel => 'Anının başlığı';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get add => 'Ekle';

  @override
  String get addedFromChat => 'Sohbetten eklendi';

  @override
  String get addedToMemories => 'Anılara eklendi ◈';

  @override
  String get messageNotFound => 'Mesaj bulunamadı';

  @override
  String get searchMessages => 'Mesajlarda ara';

  @override
  String get close => 'Kapat';

  @override
  String get firstMessageTitle => 'İlk mesajı sen yaz';

  @override
  String get searchLoadedOnly => 'Arama yalnızca yüklenen mesajlarda yapılır.';

  @override
  String get firstMessageBody =>
      'Burası yalnızca ikinize ait. Sıcak bir \"merhaba\" ile başlayın.';

  @override
  String get yourself => 'Kendine';

  @override
  String get quickMessagesTitle => 'Hızlı mesajlar';

  @override
  String get quickMessagesSubtitle =>
      'Sohbetin altında sevgi kısayollarını göster';

  @override
  String get typing => 'yazıyor';

  @override
  String thinkingOfYou(String emoji, String name) {
    return '$emoji $name seni düşünüyor.';
  }

  @override
  String get gallery => 'Galeri';

  @override
  String get photo => 'Fotoğraf';

  @override
  String get video => 'Video';

  @override
  String get file => 'Dosya';

  @override
  String get micPermission => 'Sesli mesaj için mikrofon izni gerekli.';

  @override
  String get recordingTooShort => 'Kayıt çok kısa';

  @override
  String get editMessage => 'Mesajı düzenle';

  @override
  String replyToPerson(String name) {
    return '$name kişisine yanıt';
  }

  @override
  String get messageHint => 'Mesaj yaz';

  @override
  String get search => 'Ara';

  @override
  String get recording => 'Kaydediliyor';

  @override
  String get gifSearch => 'GIF ara';

  @override
  String get reply => 'Yanıtla';

  @override
  String get copy => 'Kopyala';

  @override
  String get edit => 'Düzenle';

  @override
  String get pin => 'Sabitle';

  @override
  String get unpin => 'Sabitlemeyi kaldır';

  @override
  String get deleteForMe => 'Benden sil';

  @override
  String get deleteForAll => 'Herkesten sil';

  @override
  String get messageDeleted => 'Bu mesaj silindi';

  @override
  String get you => 'Sen';

  @override
  String get edited => 'düzenlendi';

  @override
  String get loveLove => 'Seni seviyorum';

  @override
  String get loveMiss => 'Özledim';

  @override
  String get loveHome => 'Eve geliyorum';

  @override
  String get loveCoffee => 'Kahve?';

  @override
  String get loveCall => 'Müsait misin?';

  @override
  String get loveKiss => 'Öpücük';

  @override
  String get storyTooltip => 'Hikâyemiz';

  @override
  String get timelineTooltip => 'Zaman çizelgesi';

  @override
  String get gridTooltip => 'Izgara';

  @override
  String get firstMemoryTitle => 'İlk anınızı ekleyin';

  @override
  String get noMemoryInFilter => 'Bu filtrede anı yok';

  @override
  String get memoriesEmptyBody =>
      'Fotoğraflar, videolar, bir şarkı ve birkaç satır. Hepsi yalnızca ikinize ait.';

  @override
  String get songLabel => 'Şarkımız';

  @override
  String get specialDayLabel => 'Özel gün';

  @override
  String get deleteMemoryTitle => 'Anı silinsin mi?';

  @override
  String get deleteMemoryBody =>
      'Bu anı ve içindeki tüm fotoğraf/videolar ikiniz için de kalıcı olarak silinir.';

  @override
  String get memoryNotFound => 'Anı bulunamadı';

  @override
  String get addedByMe => 'Sen ekledin';

  @override
  String addedByPartner(String name) {
    return '$name ekledi';
  }

  @override
  String get specialChip => '✦ Özel gün';

  @override
  String get travelChip => '✈ Seyahat';

  @override
  String get listenSong => 'Bu anının şarkısını dinle';

  @override
  String get invalidSongUrl => 'Şarkı bağlantısı geçerli bir URL olmalı';

  @override
  String get newMemory => 'Yeni anı';

  @override
  String get editMemory => 'Anıyı Düzenle';

  @override
  String get titleField => 'Başlık';

  @override
  String get descriptionField => 'Açıklama';

  @override
  String get dateLabel => 'Tarih';

  @override
  String get locationField => 'Konum';

  @override
  String get songUrlField => 'Şarkı bağlantısı (Spotify, YouTube)';

  @override
  String get emojiLabel => 'Emoji';

  @override
  String get specialSwitch => 'Özel gün';

  @override
  String get specialSwitchSub => '\"Özel Günler\" filtresinde görünür';

  @override
  String get travelSwitch => 'Seyahat';

  @override
  String uploading(int yuzde) {
    return 'Yükleniyor %$yuzde';
  }

  @override
  String get saveMemory => 'Anıyı Kaydet';

  @override
  String get saveChanges => 'Değişiklikleri Kaydet';

  @override
  String get photoVideo => 'Fotoğraf / Video';

  @override
  String get addToStory => 'An ekle';

  @override
  String get storyEmptyTitle => 'Hikâyenizi yazmaya başlayın';

  @override
  String get storyEmptyBody =>
      'İlk mesajınız, ilk buluşmanız, ilk tatiliniz… Dönüm noktalarınızı ekleyin.';

  @override
  String get storyTogether => 'Birlikte yazdığınız hikâye.';

  @override
  String storySince(String tarih, String gun) {
    return '$tarih tarihinden bu yana $gun gün.';
  }

  @override
  String get addToStoryTitle => 'Hikâyeye ekle';

  @override
  String get editMoment => 'Anı düzenle';

  @override
  String get deleteConfirm => 'Silinsin mi?';

  @override
  String get noteLabel => 'Not';

  @override
  String get photoSelected => 'Fotoğraf seçildi';

  @override
  String get addPhoto => 'Fotoğraf ekle';

  @override
  String get save => 'Kaydet';

  @override
  String get plansTitle => 'Planlarımız';

  @override
  String get weekdaysShort => 'Pzt|Sal|Çar|Per|Cum|Cmt|Paz';

  @override
  String get today => 'Bugün';

  @override
  String get addPlanForDay => 'Bu gün için bir plan ekle';

  @override
  String get allDay => 'Tüm gün';

  @override
  String get taskFilterOpen => 'Açık';

  @override
  String get taskFilterMine => 'Benim';

  @override
  String get taskFilterOurs => 'İkimiz';

  @override
  String get taskFilterDone => 'Tamamlanan';

  @override
  String get noDoneTasks => 'Henüz tamamlanan yok';

  @override
  String get noTasks => 'Yapılacak bir şey yok';

  @override
  String get tasksEmptyBody =>
      'Birlikte yapacaklarınızı ekleyin ve birbirinize atayın.';

  @override
  String get meLabel => 'Ben';

  @override
  String get bothLabel => 'İkimiz';

  @override
  String get newTask => 'Yeni görev';

  @override
  String get editTask => 'Görevi düzenle';

  @override
  String get assignTo => 'Kime atansın?';

  @override
  String get deleteEventTitle => 'Etkinlik silinsin mi?';

  @override
  String get newPlan => 'Yeni Plan';

  @override
  String get editPlan => 'Planı Düzenle';

  @override
  String get categoryLabel => 'Kategori';

  @override
  String get timeLabel => 'Saat';

  @override
  String get reminderField => 'Hatırlatma';

  @override
  String get repeatField => 'Tekrar';

  @override
  String get colorLabel => 'Renk';

  @override
  String get remindersInfo =>
      'Hatırlatmalar ikinize de bildirim olarak gönderilir.';

  @override
  String get catSpecial => 'Özel Gün';

  @override
  String get catDate => 'Randevu';

  @override
  String get catActivity => 'Aktivite';

  @override
  String get catTravel => 'Seyahat';

  @override
  String get catHome => 'Ev';

  @override
  String get catBirthday => 'Doğum Günü';

  @override
  String get catAnniversary => 'Yıldönümü';

  @override
  String get repeatNone => 'Tekrarlama yok';

  @override
  String get repeatDaily => 'Her gün';

  @override
  String get repeatWeekly => 'Her hafta';

  @override
  String get repeatMonthly => 'Her ay';

  @override
  String get repeatYearly => 'Her yıl';

  @override
  String get reminderNone => 'Yok';

  @override
  String get reminderNow => 'Etkinlik anında';

  @override
  String get reminder15 => '15 dakika önce';

  @override
  String get reminder60 => '1 saat önce';

  @override
  String get reminder1440 => '1 gün önce';

  @override
  String get reminder10080 => '1 hafta önce';

  @override
  String get goalsEmptyTitle => 'Ortak hedefleriniz';

  @override
  String get goalsEmptyBody =>
      '“Birlikte 100 film”, “Tatil birikimi”, “10 şehir”… İlerlemeyi birlikte izleyin.';

  @override
  String get addGoal => 'Hedef ekle';

  @override
  String get categoriesHeader => 'Kategoriler';

  @override
  String get historyHeader => 'Geçmiş sorular';

  @override
  String waitingForPartner(String name) {
    return '$name bekleniyor';
  }

  @override
  String get bothAnsweredLabel => 'İkiniz de cevapladınız 💞';

  @override
  String get yourAnswerWaiting => 'Senin cevabın bekleniyor';

  @override
  String get questionNotFound => 'Soru bulunamadı';

  @override
  String get answerHint => 'İçinden geldiği gibi yaz';

  @override
  String partnerAnsweredUnlock(String name) {
    return '$name cevapladı. Sen de paylaşınca cevaplar açılacak.';
  }

  @override
  String answerHiddenUntilPartner(String name) {
    return 'Cevabın, $name da cevaplayana kadar gizli kalır.';
  }

  @override
  String partnerNotAnswered(String name) {
    return '$name henüz cevaplamadı. Cevapladığında burada açılacak.';
  }

  @override
  String get qcatRomantic => 'Romantik';

  @override
  String get qcatFun => 'Eğlenceli';

  @override
  String get qcatPast => 'Geçmiş';

  @override
  String get qcatFuture => 'Gelecek';

  @override
  String get qcatDreams => 'Hayaller';

  @override
  String get qcatRelationship => 'İlişki';

  @override
  String get qcatTravel => 'Seyahat';

  @override
  String get qcatFilm => 'Film';

  @override
  String get qcatMusic => 'Müzik';

  @override
  String get qcatKnow => 'Birbirimizi ne kadar tanıyoruz?';

  @override
  String get opened => 'Açıldı';

  @override
  String opensInDays(int n) {
    return '$n gün sonra açılacak';
  }

  @override
  String opensInHours(int n) {
    return '$n saat sonra açılacak';
  }

  @override
  String opensInMinutes(int n) {
    return '$n dakika sonra açılacak';
  }

  @override
  String get createCapsule => 'Kapsül oluştur';

  @override
  String get capsuleEmptyTitle => 'Geleceğe bir mektup bırak';

  @override
  String capsuleEmptyBody(String name) {
    return '$name için bir mesaj, fotoğraf, video ya da ses kaydı kilitle. Seçtiğin gün gelene kadar açılamaz.';
  }

  @override
  String get forYouHeader => 'Sana bırakılanlar';

  @override
  String fromPartner(String name) {
    return '$name bıraktı';
  }

  @override
  String forPartnerHeader(String name) {
    return '$name için bıraktıkların';
  }

  @override
  String get youLeft => 'Sen bıraktın';

  @override
  String get capsuleNotFound => 'Kapsül bulunamadı';

  @override
  String get fromYou => 'Senden';

  @override
  String fromPartnerLabel(String name) {
    return '$name\'den';
  }

  @override
  String capsuleFrom(String kimden) {
    return '$kimden bir kapsül';
  }

  @override
  String partnerLeftCapsule(String name) {
    return '$name sana bir kapsül bıraktı';
  }

  @override
  String lockedUntil(String tarih) {
    return 'Kilitli · $tarih açılacak';
  }

  @override
  String lockedOn(String tarih) {
    return '$tarih tarihinde kilitlendi';
  }

  @override
  String get contentNotFound => 'İçerik bulunamadı';

  @override
  String get willNotifyYou => 'Zamanı geldiğinde sana haber vereceğiz.';

  @override
  String get dayUnit => 'gün';

  @override
  String get hourUnit => 'saat';

  @override
  String get minuteUnit => 'dakika';

  @override
  String get secondUnit => 'saniye';

  @override
  String get capsuleNeedsContent => 'Kapsüle bir mesaj ya da medya ekleyin.';

  @override
  String get openTimeFuture => 'Açılma zamanı gelecekte olmalı.';

  @override
  String get lockConfirmTitle => 'Kapsül kilitlensin mi?';

  @override
  String lockConfirmBody(String tarih) {
    return 'Kilitlendikten sonra içerik değiştirilemez ve $tarih tarihinden önce açılamaz.';
  }

  @override
  String get lockConfirm => 'Kilitle';

  @override
  String get capsuleLocked => 'Kapsül kilitlendi 🔒';

  @override
  String get newCapsule => 'Yeni Kapsül';

  @override
  String get toWhom => 'Kime';

  @override
  String get openDateLabel => 'Açılma tarihi';

  @override
  String get capsuleTitleField => 'Başlık (kilitliyken görünür)';

  @override
  String get capsuleTitleHint => 'Yıldönümümüz için';

  @override
  String get messageLabel => 'Mesaj';

  @override
  String get stopLabel => 'Durdur';

  @override
  String get voiceLabel => 'Ses';

  @override
  String get lockCapsule => 'Kapsülü Kilitle';

  @override
  String get pickCoverPhoto => 'Kapak fotoğrafı seç';

  @override
  String get useDefaultCover => 'Varsayılan görsele dön';

  @override
  String get coverUploading => 'Kapak fotoğrafı yükleniyor';

  @override
  String get pickFromGallery => 'Galeriden seç';

  @override
  String get takePhoto => 'Fotoğraf çek';

  @override
  String get editProfileTitle => 'Profili Düzenle';

  @override
  String get birthdayLabel => 'Doğum günü';

  @override
  String get profileTitle => 'Profil';

  @override
  String get yourPartner => 'Partnerin';

  @override
  String get relationshipStartLabel => 'İlişki başlangıcı';

  @override
  String get anniversaryLabel => 'Yıldönümü';

  @override
  String get yourBirthday => 'Doğum günün';

  @override
  String partnerBirthday(String name) {
    return '$name doğum günü';
  }

  @override
  String get addLabel => 'Ekle';

  @override
  String get selectStartDate => 'Başlangıç tarihini seçin';

  @override
  String get relationshipTitle => 'İlişkimiz';

  @override
  String get relationshipExplain =>
      'Gün sayacı ve yıldönümü hatırlatmaları bu tarihlere göre hesaplanır. İkiniz de düzenleyebilirsiniz.';

  @override
  String get relationshipStartDateLabel => 'İlişki başlangıç tarihi';

  @override
  String daysTogetherLong(String n) {
    return '$n gündür birlikte';
  }

  @override
  String get anniversaryOptional => 'Yıldönümü (farklıysa, ör. evlilik)';

  @override
  String get homeCoverPhoto => 'Ana ekran kapak fotoğrafı';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get notificationsLabel => 'Bildirimler';

  @override
  String get privacyLabel => 'Gizlilik';

  @override
  String get themeLabel => 'Tema';

  @override
  String get appLockLabel => 'Uygulama kilidi';

  @override
  String get partnerManagement => 'Partner yönetimi';

  @override
  String get accountLabel => 'Hesap';

  @override
  String get feedbackTitle => 'Geri bildirim';

  @override
  String get feedbackSubtitle => 'Beta hakkında ne düşünüyorsun?';

  @override
  String get updatesTitle => 'Güncellemeler';

  @override
  String get e2eeKeysTitle => 'Şifreleme anahtarları';

  @override
  String get e2eeKeysSubtitle => 'Uçtan uca şifreleme için anahtar paylaşımı';

  @override
  String get signOutConfirm => 'Çıkış yapılsın mı?';

  @override
  String get appTagline => 'VISAL · İkinize ait bir dünya.';

  @override
  String get emailOpenFailed =>
      'E-posta uygulaması açılamadı. Bize admin@rslaltnpnr.com.tr adresinden yazabilirsin.';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get onLabel => 'Açık';

  @override
  String get offLabel => 'Kapalı';

  @override
  String get lightThemeSub => 'Fildişi ve gül tonları';

  @override
  String get darkThemeSub => 'Gece mürdümü';

  @override
  String get systemThemeSub => 'Cihaz ayarını izle';

  @override
  String get onlineStatus => 'Çevrimiçi durumu';

  @override
  String get onlineStatusSub => 'Partnerin çevrimiçi olduğunu görebilir';

  @override
  String get lastSeen => 'Son görülme';

  @override
  String get readReceipts => 'Okundu bilgisi';

  @override
  String get readReceiptsSub =>
      'Kapatırsan partnerinin okundu bilgisini de göremezsin';

  @override
  String get moodVisibility => 'Ruh hali görünürlüğü';

  @override
  String get notifContent => 'Bildirim içeriği';

  @override
  String get notifNormal => 'Normal';

  @override
  String get notifNormalOrnek => '\"Selin: Seni özledim 🥺\"';

  @override
  String get notifHidden => 'Gizli';

  @override
  String get notifHiddenOrnek => '\"VISAL - Yeni mesaj\"';

  @override
  String get privacyExplain =>
      'Tüm verileriniz yalnızca siz ve partneriniz tarafından erişilebilir; güvenlik kuralları üçüncü kişilerin erişimini sunucu tarafında engeller.';

  @override
  String get notifOff => 'Bildirimler kapalı';

  @override
  String get notifOffBody =>
      'Partnerinden gelen mesajları kaçırmamak için bildirim iznini aç.';

  @override
  String get allowButton => 'İzin ver';

  @override
  String get newMessage => 'Yeni mesaj';

  @override
  String get partnerThinking => 'Partner seni düşünüyor';

  @override
  String get capsuleOpened => 'Kapsül açıldı';

  @override
  String get upcomingSpecial => 'Yaklaşan özel gün ve hatırlatmalar';

  @override
  String get dailyQuestion => 'Günün sorusu';

  @override
  String get changePassword => 'Şifreyi değiştir';

  @override
  String get downloadData => 'Verileri indir';

  @override
  String get downloadDataSub =>
      'Profilin, mesajlar, anılar ve planların JSON kopyası';

  @override
  String get deleteAccount => 'Hesabı sil';

  @override
  String get deleteAccountSub =>
      'Hesabın ve ortak alanınız kalıcı olarak silinir';

  @override
  String get deleteConfirmTitle => 'Hesabın kalıcı olarak silinsin mi?';

  @override
  String get deleteConfirmBody =>
      'Bu işlem geri alınamaz. Hesabın, eşleşmen ve ortak alanınızdaki tüm mesaj, anı, plan ve dosyalar silinir.';

  @override
  String get deleteConfirmHint => 'Onaylamak için SİL yaz';

  @override
  String get passwordUpdated => 'Şifren güncellendi';

  @override
  String get currentPassword => 'Mevcut şifre';

  @override
  String get dataExportSubject => 'VISAL verilerim';

  @override
  String get appLockTitle => 'Uygulama Kilidi';

  @override
  String get faceIdLabel => 'Face ID';

  @override
  String get fingerprintLabel => 'Parmak izi';

  @override
  String get biometricLabel => 'Biyometrik';

  @override
  String get pinLock => 'PIN ile kilitle';

  @override
  String get pinLockSub => 'Uygulama açılırken 4 haneli PIN iste';

  @override
  String openWithBio(String label) {
    return '$label ile aç';
  }

  @override
  String get verifyFailed => 'Doğrulama başarısız';

  @override
  String get changePin => 'PIN\'i değiştir';

  @override
  String get autoLock => 'Otomatik kilit';

  @override
  String get immediately => 'Hemen';

  @override
  String get after30 => '30 saniye sonra';

  @override
  String get after5min => '5 dakika sonra';

  @override
  String get setNewPin => 'Yeni PIN belirle';

  @override
  String get reenterPin => 'PIN\'i tekrar gir';

  @override
  String get pinsDontMatch => 'PIN\'ler eşleşmedi, baştan dene';

  @override
  String get choose4Pin => '4 haneli bir PIN seç';

  @override
  String get appLocked => 'VISAL kilitli';

  @override
  String get tooManyAttempts => 'Çok fazla hatalı deneme. Biraz bekleyin.';

  @override
  String get wrongPin => 'PIN hatalı, tekrar deneyin';

  @override
  String get enterPin => 'Devam etmek için PIN\'inizi girin';

  @override
  String get endPairingTitle => 'Eşleşme sonlandırılsın mı?';

  @override
  String endPairingBody(String name) {
    return '$name ile ortak alanınız kapatılır. Sohbet, anılar ve planlar ikiniz için de erişilemez olur ve 30 gün sonra kalıcı olarak silinir.';
  }

  @override
  String get endPairingConfirm => 'Eşleşmeyi bitir';

  @override
  String get partnerManagementTitle => 'Partner Yönetimi';

  @override
  String togetherSince(String tarih) {
    return '$tarih tarihinden beri VISAL\'da';
  }

  @override
  String get partnerExplain =>
      'VISAL\'da her kullanıcı aynı anda yalnızca bir partnerle eşleşebilir. Eşleşmeyi bitirirsen yeni bir davet koduyla tekrar eşleşebilirsin.';

  @override
  String get endPairingButton => 'Eşleşmeyi sonlandır';

  @override
  String get updateButton => 'Güncelle';

  @override
  String get noNotificationsYet => 'Henüz bildirim yok';

  @override
  String get notificationsEmptyBody =>
      'Yeni anılar, açılan kapsüller ve yaklaşan özel günler burada görünür.';

  @override
  String get errorTitle => 'Bir sorun oluştu';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get verifyEmailTitle => 'E-postanı doğrula';

  @override
  String verifyEmailBody(String email) {
    return '$email adresine bir doğrulama bağlantısı gönderdik. Bağlantıya dokunduktan sonra giriş yapabilirsin.';
  }

  @override
  String updateReadyTitle(int n) {
    return 'Yeni sürüm hazır · build $n';
  }

  @override
  String get later => 'Sonra';

  @override
  String downloadMb(int mb) {
    return 'İndir ($mb MB)';
  }

  @override
  String get downloadFailed => 'İndirme sayfası açılamadı.';

  @override
  String get okButton => 'Tamam';

  @override
  String get errInvalidCredentials => 'E-posta veya şifre hatalı.';

  @override
  String get errEmailNotConfirmed =>
      'E-posta adresin henüz doğrulanmadı. Gelen kutundaki bağlantıya dokun.';

  @override
  String get errUserExists => 'Bu e-posta ile zaten bir hesap var.';

  @override
  String get errWeakPassword => 'Şifre çok zayıf.';

  @override
  String get errRateLimit =>
      'Çok fazla deneme yapıldı. Lütfen biraz sonra tekrar deneyin.';

  @override
  String get errSamePassword => 'Yeni şifre eskisiyle aynı olamaz.';

  @override
  String get errCancelled => 'İşlem iptal edildi.';

  @override
  String get errNetwork => 'İnternet bağlantınızı kontrol edin.';

  @override
  String get errGeneric => 'Beklenmeyen bir hata oluştu. Tekrar deneyin.';

  @override
  String get errFileTooLarge => 'Dosya çok büyük.';

  @override
  String get errUploadFailed => 'Dosya yüklenemedi. Tekrar deneyin.';

  @override
  String get errMediaPermission => 'Medya izni alınamadı.';

  @override
  String get errEncryptionKey => 'Şifreleme anahtarı bulunamadı.';

  @override
  String get errDownload => 'Medya indirilemedi.';

  @override
  String get errAlreadyExists => 'Bu kayıt zaten mevcut.';

  @override
  String get errOperationFailed => 'İşlem tamamlanamadı. Tekrar deneyin.';
}
