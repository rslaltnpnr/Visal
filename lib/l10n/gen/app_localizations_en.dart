// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Visal';

  @override
  String get welcomeTagline => 'Designed just for the two of you.';

  @override
  String get start => 'Let\'s start';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in to your world.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get forgotPassword => 'Forgot password';

  @override
  String get signIn => 'Sign in';

  @override
  String get noAccount => 'No account yet?';

  @override
  String get createAccount => 'Create account';

  @override
  String get skip => 'Skip';

  @override
  String get continueLabel => 'Continue';

  @override
  String get haveAccount => 'I already have an account';

  @override
  String get onboardTitle1 => 'Just the two of you.';

  @override
  String get onboardText1 =>
      'No other users, followers or explore feed. VISAL belongs only to you.';

  @override
  String get onboardTitle2 => 'Your memories together.';

  @override
  String get onboardText2 =>
      'Keep your photos, special days and the moments you lived together.';

  @override
  String get onboardTitle3 => 'Closer.';

  @override
  String get onboardText3 =>
      'Chat, answer daily questions and share the little moments of your relationship.';

  @override
  String get onboardTitle4 => 'Privacy comes first.';

  @override
  String get onboardText4 =>
      'VISAL is designed as a private space for two people.';

  @override
  String get registerSubtitle => 'Set up your world in a few steps.';

  @override
  String get nameLabel => 'Your name';

  @override
  String get betaCodeLabel => 'Beta invite code';

  @override
  String get betaCodeHint => 'Enter your beta invite code';

  @override
  String get passwordRepeat => 'Password (again)';

  @override
  String get passwordsDontMatch => 'Passwords don\'t match';

  @override
  String get registerTerms =>
      'By creating an account you accept the Terms of Use and Privacy Policy. Your data can only be seen by you and your partner.';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get betaInfoWhat => 'What is a beta invite code?';

  @override
  String get betaInfoBody =>
      'Visal is in closed beta. You can\'t create an account without a code.\n\n· Each code is for one couple: you and your partner can create two accounts with the same code.\n· The code comes from the developer (admin@rslaltnpnr.com.tr) or the couple who invited you.\n· Setup: download and install the APK, then sign up with the code and your email.\n· Issues or ideas: the beta form on the Visal page or admin@rslaltnpnr.com.tr.';

  @override
  String get forgotTitle => 'Reset your password';

  @override
  String get forgotSubtitle =>
      'We\'ll send a reset link to your email address.';

  @override
  String get linkSent => 'Link sent';

  @override
  String linkSentBody(String email) {
    return 'Use the link sent to $email to set a new password.';
  }

  @override
  String get backToLogin => 'Back to sign in';

  @override
  String get sendLink => 'Send link';

  @override
  String get newPasswordTitle => 'New password';

  @override
  String get newPasswordSubtitle => 'Choose a new password for your account.';

  @override
  String get newPassword => 'New password';

  @override
  String get newPasswordRepeat => 'New password (again)';

  @override
  String get savePassword => 'Save password';

  @override
  String get passwordSaved => 'Your new password is saved.';

  @override
  String get partner => 'Your partner';

  @override
  String get pairingCodeTitle => 'Partner\'s code';

  @override
  String get invalidCodeFormat => 'Code must look like VISAL-XXXXX';

  @override
  String get enterPartnerCode => 'Enter the code your partner shared.';

  @override
  String get requestSent => 'Request sent';

  @override
  String requestSentBody(String name) {
    return 'Once $name approves, your shared space opens automatically.';
  }

  @override
  String get requestRejected =>
      'Request rejected. Check the code and try again.';

  @override
  String get inviteTitle => 'Invite code';

  @override
  String get inviteBody =>
      'Share this code with your partner. When they enter it, you get a request to approve.';

  @override
  String inviteShareText(String name, String code) {
    return '$name invites you to VISAL. For a world of your own, enter this code under \"Enter partner\'s code\" in the app: $code';
  }

  @override
  String get inviteShareSubject => 'VISAL invite code';

  @override
  String get signOut => 'Sign out';

  @override
  String pairGreeting(String name) {
    return 'Hello $name,';
  }

  @override
  String get pairGreetingEmpty => 'Hello,';

  @override
  String get pairHeadline => 'Create your shared space.';

  @override
  String get pairExplain =>
      'In VISAL every user pairs with exactly one partner. Once you pair, you get a private space only the two of you can reach.';

  @override
  String get createInvite => 'Create invite code';

  @override
  String get requestInvalid => 'This request is no longer valid';

  @override
  String get back => 'Go back';

  @override
  String pairRequestMessage(String name) {
    return '$name wants to pair with you on VISAL.';
  }

  @override
  String get pairRequestExplain =>
      'When you accept, a private space only the two of you can reach is created. A user can pair with just one partner.';

  @override
  String get accept => 'Accept';

  @override
  String get reject => 'Reject';

  @override
  String get pairedTitle => 'This is yours now, together.';

  @override
  String get startExploring => 'Start exploring';

  @override
  String get scanTitle => 'Scan QR code';

  @override
  String get scanHint =>
      'Align the VISAL QR code on your partner\'s screen with the frame.';

  @override
  String get shareCodeSubtitle => 'Share your code or QR with your partner.';

  @override
  String get enterPartnerCodeTitle => 'Enter partner\'s code';

  @override
  String get enterCodeSubtitle => 'Type the VISAL-XXXXX code or scan the QR.';

  @override
  String get shareCode => 'Share code';

  @override
  String get thisWeek => 'This week';

  @override
  String get messagesShort => 'messages';

  @override
  String get memoriesShort => 'memories';

  @override
  String get plansShort => 'plans';

  @override
  String get milestones => 'Milestones';

  @override
  String get we => 'Us';

  @override
  String get addStartDate => 'Add your start date';

  @override
  String get yourOwnSpace => 'A space of your own.';

  @override
  String get daysTogetherShort => 'days together';

  @override
  String get relationshipSummary => 'Our relationship';

  @override
  String get relationshipSummaryText =>
      'Deeper bonds, prettier moments. Your story grows more special every day.';

  @override
  String get daysTogether => 'Days together';

  @override
  String get niceMoments => 'Nice memories';

  @override
  String get plansTogether => 'Plans together';

  @override
  String get quickAccess => 'Quick access';

  @override
  String get seeAll => 'See all';

  @override
  String get chatTitle => 'Chat';

  @override
  String get chatSubtitle => 'Talk closer.';

  @override
  String get memoriesTitle => 'Our memories';

  @override
  String get memoriesSubtitle => 'Collect your nice moments.';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get calendarSubtitle => 'Plan your special days.';

  @override
  String get questionsTitle => 'Questions';

  @override
  String get questionsSubtitle => 'Get to know each other better.';

  @override
  String get all => 'All';

  @override
  String get shareYourAnswer => 'Share your answer';

  @override
  String get viewAnswers => 'View answers';

  @override
  String get answerSent => 'Answer sent';

  @override
  String get questionOfTheDay => 'Question of the day';

  @override
  String answersUnlockWhenPartner(String name) {
    return 'Answers unlock when $name answers.';
  }

  @override
  String get upcoming => 'Upcoming';

  @override
  String get addSpecialDays =>
      'Add your special days; the countdown starts here.';

  @override
  String get howDoYouFeelToday => 'How do you feel today?';

  @override
  String todayMood(String durum) {
    return 'Today\'s mood: $durum';
  }

  @override
  String get memoryCapsule => 'Memory capsule';

  @override
  String get leaveNoteToFuture => 'Leave a note for the future.';

  @override
  String get ourStory => 'Our story';

  @override
  String get fromFirstMessage => 'From the first message to today.';

  @override
  String moreMemories(int n) {
    return '+$n more memories';
  }

  @override
  String get tasksTitle => 'Tasks';

  @override
  String get goalsTitle => 'Goals';

  @override
  String get copied => 'Copied';

  @override
  String get deleteForAllTitle => 'Delete for everyone?';

  @override
  String get deleteForAllBody =>
      'This message will be removed for both of you.';

  @override
  String get delete => 'Delete';

  @override
  String get chatMemoryTitle => 'A memory from chat';

  @override
  String get addToMemoryTitle => 'Add to memory';

  @override
  String get memoryTitleLabel => 'Memory title';

  @override
  String get cancel => 'Cancel';

  @override
  String get add => 'Add';

  @override
  String get addedFromChat => 'Added from chat';

  @override
  String get addedToMemories => 'Added to memories ◈';

  @override
  String get messageNotFound => 'Message not found';

  @override
  String get searchMessages => 'Search messages';

  @override
  String get close => 'Close';

  @override
  String get firstMessageTitle => 'Write the first message';

  @override
  String get searchLoadedOnly => 'Search only covers loaded messages.';

  @override
  String get firstMessageBody =>
      'This place is only yours. Start with a warm \"hello\".';

  @override
  String get yourself => 'Yourself';

  @override
  String get quickMessagesTitle => 'Quick messages';

  @override
  String get quickMessagesSubtitle => 'Show love shortcuts under the chat';

  @override
  String get typing => 'typing';

  @override
  String thinkingOfYou(String emoji, String name) {
    return '$emoji $name is thinking of you.';
  }

  @override
  String get gallery => 'Gallery';

  @override
  String get photo => 'Photo';

  @override
  String get video => 'Video';

  @override
  String get file => 'File';

  @override
  String get micPermission =>
      'Microphone permission is needed for voice messages.';

  @override
  String get recordingTooShort => 'Recording too short';

  @override
  String get editMessage => 'Edit message';

  @override
  String replyToPerson(String name) {
    return 'Reply to $name';
  }

  @override
  String get messageHint => 'Write a message';

  @override
  String get search => 'Search';

  @override
  String get recording => 'Recording';

  @override
  String get gifSearch => 'Search GIF';

  @override
  String get reply => 'Reply';

  @override
  String get copy => 'Copy';

  @override
  String get edit => 'Edit';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get deleteForMe => 'Delete for me';

  @override
  String get deleteForAll => 'Delete for everyone';

  @override
  String get messageDeleted => 'This message was deleted';

  @override
  String get you => 'You';

  @override
  String get edited => 'edited';

  @override
  String get loveLove => 'I love you';

  @override
  String get loveMiss => 'Miss you';

  @override
  String get loveHome => 'Coming home';

  @override
  String get loveCoffee => 'Coffee?';

  @override
  String get loveCall => 'Are you free?';

  @override
  String get loveKiss => 'Kiss';

  @override
  String get storyTooltip => 'Our story';

  @override
  String get timelineTooltip => 'Timeline';

  @override
  String get gridTooltip => 'Grid';

  @override
  String get firstMemoryTitle => 'Add your first memory';

  @override
  String get noMemoryInFilter => 'No memories in this filter';

  @override
  String get memoriesEmptyBody =>
      'Photos, videos, a song and a few lines. All only yours.';

  @override
  String get songLabel => 'Our song';

  @override
  String get specialDayLabel => 'Special day';

  @override
  String get deleteMemoryTitle => 'Delete this memory?';

  @override
  String get deleteMemoryBody =>
      'This memory and all its photos/videos are permanently deleted for both of you.';

  @override
  String get memoryNotFound => 'Memory not found';

  @override
  String get addedByMe => 'You added it';

  @override
  String addedByPartner(String name) {
    return '$name added it';
  }

  @override
  String get specialChip => '✦ Special day';

  @override
  String get travelChip => '✈ Travel';

  @override
  String get listenSong => 'Listen to this memory\'s song';

  @override
  String get invalidSongUrl => 'Song link must be a valid URL';

  @override
  String get newMemory => 'New memory';

  @override
  String get editMemory => 'Edit memory';

  @override
  String get titleField => 'Title';

  @override
  String get descriptionField => 'Description';

  @override
  String get dateLabel => 'Date';

  @override
  String get locationField => 'Location';

  @override
  String get songUrlField => 'Song link (Spotify, YouTube)';

  @override
  String get emojiLabel => 'Emoji';

  @override
  String get specialSwitch => 'Special day';

  @override
  String get specialSwitchSub => 'Appears in the \"Special days\" filter';

  @override
  String get travelSwitch => 'Travel';

  @override
  String uploading(int yuzde) {
    return 'Uploading $yuzde%';
  }

  @override
  String get saveMemory => 'Save memory';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get photoVideo => 'Photo / Video';

  @override
  String get addToStory => 'Add moment';

  @override
  String get storyEmptyTitle => 'Start writing your story';

  @override
  String get storyEmptyBody =>
      'Your first message, first date, first trip… Add your milestones.';

  @override
  String get storyTogether => 'The story you wrote together.';

  @override
  String storySince(String tarih, String gun) {
    return '$gun days since $tarih.';
  }

  @override
  String get addToStoryTitle => 'Add to story';

  @override
  String get editMoment => 'Edit moment';

  @override
  String get deleteConfirm => 'Delete?';

  @override
  String get noteLabel => 'Note';

  @override
  String get photoSelected => 'Photo selected';

  @override
  String get addPhoto => 'Add photo';

  @override
  String get save => 'Save';

  @override
  String get plansTitle => 'Our plans';

  @override
  String get weekdaysShort => 'Mon|Tue|Wed|Thu|Fri|Sat|Sun';

  @override
  String get today => 'Today';

  @override
  String get addPlanForDay => 'Add a plan for this day';

  @override
  String get allDay => 'All day';

  @override
  String get taskFilterOpen => 'Open';

  @override
  String get taskFilterMine => 'Mine';

  @override
  String get taskFilterOurs => 'Ours';

  @override
  String get taskFilterDone => 'Done';

  @override
  String get noDoneTasks => 'Nothing done yet';

  @override
  String get noTasks => 'Nothing to do';

  @override
  String get tasksEmptyBody =>
      'Add things to do together and assign them to each other.';

  @override
  String get meLabel => 'Me';

  @override
  String get bothLabel => 'Both';

  @override
  String get newTask => 'New task';

  @override
  String get editTask => 'Edit task';

  @override
  String get assignTo => 'Assign to?';

  @override
  String get deleteEventTitle => 'Delete event?';

  @override
  String get newPlan => 'New plan';

  @override
  String get editPlan => 'Edit plan';

  @override
  String get categoryLabel => 'Category';

  @override
  String get timeLabel => 'Time';

  @override
  String get reminderField => 'Reminder';

  @override
  String get repeatField => 'Repeat';

  @override
  String get colorLabel => 'Colour';

  @override
  String get remindersInfo =>
      'Reminders are sent to both of you as notifications.';

  @override
  String get catSpecial => 'Special day';

  @override
  String get catDate => 'Date';

  @override
  String get catActivity => 'Activity';

  @override
  String get catTravel => 'Travel';

  @override
  String get catHome => 'Home';

  @override
  String get catBirthday => 'Birthday';

  @override
  String get catAnniversary => 'Anniversary';

  @override
  String get repeatNone => 'No repeat';

  @override
  String get repeatDaily => 'Every day';

  @override
  String get repeatWeekly => 'Every week';

  @override
  String get repeatMonthly => 'Every month';

  @override
  String get repeatYearly => 'Every year';

  @override
  String get reminderNone => 'None';

  @override
  String get reminderNow => 'At the event';

  @override
  String get reminder15 => '15 minutes before';

  @override
  String get reminder60 => '1 hour before';

  @override
  String get reminder1440 => '1 day before';

  @override
  String get reminder10080 => '1 week before';

  @override
  String get goalsEmptyTitle => 'Your shared goals';

  @override
  String get goalsEmptyBody =>
      '\"100 movies together\", \"Holiday savings\", \"10 cities\"… Watch the progress together.';

  @override
  String get addGoal => 'Add goal';

  @override
  String get categoriesHeader => 'Categories';

  @override
  String get historyHeader => 'Past questions';

  @override
  String waitingForPartner(String name) {
    return 'Waiting for $name';
  }

  @override
  String get bothAnsweredLabel => 'You both answered 💞';

  @override
  String get yourAnswerWaiting => 'Waiting for your answer';

  @override
  String get questionNotFound => 'Question not found';

  @override
  String get answerHint => 'Write what feels natural';

  @override
  String partnerAnsweredUnlock(String name) {
    return '$name answered. Answers unlock when you share yours.';
  }

  @override
  String answerHiddenUntilPartner(String name) {
    return 'Your answer stays hidden until $name answers too.';
  }

  @override
  String partnerNotAnswered(String name) {
    return '$name hasn\'t answered yet. It will open here when they do.';
  }

  @override
  String get qcatRomantic => 'Romantic';

  @override
  String get qcatFun => 'Fun';

  @override
  String get qcatPast => 'Past';

  @override
  String get qcatFuture => 'Future';

  @override
  String get qcatDreams => 'Dreams';

  @override
  String get qcatRelationship => 'Relationship';

  @override
  String get qcatTravel => 'Travel';

  @override
  String get qcatFilm => 'Movies';

  @override
  String get qcatMusic => 'Music';

  @override
  String get qcatKnow => 'How well do we know each other?';

  @override
  String get opened => 'Opened';

  @override
  String opensInDays(int n) {
    return 'Opens in $n days';
  }

  @override
  String opensInHours(int n) {
    return 'Opens in $n hours';
  }

  @override
  String opensInMinutes(int n) {
    return 'Opens in $n minutes';
  }

  @override
  String get createCapsule => 'Create capsule';

  @override
  String get capsuleEmptyTitle => 'Leave a letter for the future';

  @override
  String capsuleEmptyBody(String name) {
    return 'Lock a message, photo, video or voice note for $name. It can\'t be opened until the day you choose.';
  }

  @override
  String get forYouHeader => 'Left for you';

  @override
  String fromPartner(String name) {
    return 'from $name';
  }

  @override
  String forPartnerHeader(String name) {
    return 'What you left for $name';
  }

  @override
  String get youLeft => 'You left it';

  @override
  String get capsuleNotFound => 'Capsule not found';

  @override
  String get fromYou => 'from you';

  @override
  String fromPartnerLabel(String name) {
    return 'from $name';
  }

  @override
  String capsuleFrom(String kimden) {
    return 'A capsule $kimden';
  }

  @override
  String partnerLeftCapsule(String name) {
    return '$name left you a capsule';
  }

  @override
  String lockedUntil(String tarih) {
    return 'Locked · opens $tarih';
  }

  @override
  String lockedOn(String tarih) {
    return 'Locked on $tarih';
  }

  @override
  String get contentNotFound => 'Content not found';

  @override
  String get willNotifyYou => 'We\'ll let you know when it\'s time.';

  @override
  String get dayUnit => 'day';

  @override
  String get hourUnit => 'hour';

  @override
  String get minuteUnit => 'minute';

  @override
  String get secondUnit => 'second';

  @override
  String get capsuleNeedsContent => 'Add a message or media to the capsule.';

  @override
  String get openTimeFuture => 'The opening time must be in the future.';

  @override
  String get lockConfirmTitle => 'Lock the capsule?';

  @override
  String lockConfirmBody(String tarih) {
    return 'Once locked, the content can\'t be changed and it can\'t open before $tarih.';
  }

  @override
  String get lockConfirm => 'Lock';

  @override
  String get capsuleLocked => 'Capsule locked 🔒';

  @override
  String get newCapsule => 'New capsule';

  @override
  String get toWhom => 'To';

  @override
  String get openDateLabel => 'Opening date';

  @override
  String get capsuleTitleField => 'Title (visible while locked)';

  @override
  String get capsuleTitleHint => 'For our anniversary';

  @override
  String get messageLabel => 'Message';

  @override
  String get stopLabel => 'Stop';

  @override
  String get voiceLabel => 'Voice';

  @override
  String get lockCapsule => 'Lock capsule';

  @override
  String get pickCoverPhoto => 'Choose cover photo';

  @override
  String get useDefaultCover => 'Use default image';

  @override
  String get coverUploading => 'Uploading cover photo';

  @override
  String get pickFromGallery => 'Choose from gallery';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get editProfileTitle => 'Edit profile';

  @override
  String get birthdayLabel => 'Birthday';

  @override
  String get profileTitle => 'Profile';

  @override
  String get yourPartner => 'Your partner';

  @override
  String get relationshipStartLabel => 'Relationship start';

  @override
  String get anniversaryLabel => 'Anniversary';

  @override
  String get yourBirthday => 'Your birthday';

  @override
  String partnerBirthday(String name) {
    return '$name\'s birthday';
  }

  @override
  String get addLabel => 'Add';

  @override
  String get selectStartDate => 'Choose the start date';

  @override
  String get relationshipTitle => 'Our relationship';

  @override
  String get relationshipExplain =>
      'The day counter and anniversary reminders use these dates. Both of you can edit them.';

  @override
  String get relationshipStartDateLabel => 'Relationship start date';

  @override
  String daysTogetherLong(String n) {
    return '$n days together';
  }

  @override
  String get anniversaryOptional => 'Anniversary (if different, e.g. wedding)';

  @override
  String get homeCoverPhoto => 'Home cover photo';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get notificationsLabel => 'Notifications';

  @override
  String get privacyLabel => 'Privacy';

  @override
  String get themeLabel => 'Theme';

  @override
  String get appLockLabel => 'App lock';

  @override
  String get partnerManagement => 'Partner management';

  @override
  String get accountLabel => 'Account';

  @override
  String get feedbackTitle => 'Feedback';

  @override
  String get feedbackSubtitle => 'What do you think about the beta?';

  @override
  String get updatesTitle => 'Updates';

  @override
  String get e2eeKeysTitle => 'Encryption keys';

  @override
  String get e2eeKeysSubtitle => 'Key sharing for end-to-end encryption';

  @override
  String get signOutConfirm => 'Sign out?';

  @override
  String get appTagline => 'VISAL · A world of your own.';

  @override
  String get emailOpenFailed =>
      'Couldn\'t open your email app. Write to us at admin@rslaltnpnr.com.tr.';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get onLabel => 'On';

  @override
  String get offLabel => 'Off';

  @override
  String get lightThemeSub => 'Ivory and rose tones';

  @override
  String get darkThemeSub => 'Midnight plum';

  @override
  String get systemThemeSub => 'Follow device setting';

  @override
  String get onlineStatus => 'Online status';

  @override
  String get onlineStatusSub => 'Your partner can see when you\'re online';

  @override
  String get lastSeen => 'Last seen';

  @override
  String get readReceipts => 'Read receipts';

  @override
  String get readReceiptsSub =>
      'If you turn it off, you can\'t see your partner\'s read receipts either';

  @override
  String get moodVisibility => 'Mood visibility';

  @override
  String get notifContent => 'Notification content';

  @override
  String get notifNormal => 'Normal';

  @override
  String get notifNormalOrnek => '\"Selin: Miss you 🥺\"';

  @override
  String get notifHidden => 'Hidden';

  @override
  String get notifHiddenOrnek => '\"VISAL - New message\"';

  @override
  String get privacyExplain =>
      'All your data is only reachable by you and your partner; security rules block third parties on the server side.';

  @override
  String get notifOff => 'Notifications are off';

  @override
  String get notifOffBody =>
      'Turn on notification permission so you don\'t miss messages from your partner.';

  @override
  String get allowButton => 'Allow';

  @override
  String get newMessage => 'New message';

  @override
  String get partnerThinking => 'Your partner is thinking of you';

  @override
  String get capsuleOpened => 'Capsule opened';

  @override
  String get upcomingSpecial => 'Upcoming special days and reminders';

  @override
  String get dailyQuestion => 'Question of the day';

  @override
  String get changePassword => 'Change password';

  @override
  String get downloadData => 'Download my data';

  @override
  String get downloadDataSub =>
      'JSON copy of your profile, messages, memories and plans';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountSub =>
      'Your account and shared space are permanently deleted';

  @override
  String get deleteConfirmTitle => 'Permanently delete your account?';

  @override
  String get deleteConfirmBody =>
      'This cannot be undone. Your account, pairing and all messages, memories, plans and files in your shared space are deleted.';

  @override
  String get deleteConfirmHint => 'Type DELETE to confirm';

  @override
  String get passwordUpdated => 'Your password is updated';

  @override
  String get currentPassword => 'Current password';

  @override
  String get dataExportSubject => 'my VISAL data';

  @override
  String get appLockTitle => 'App Lock';

  @override
  String get faceIdLabel => 'Face ID';

  @override
  String get fingerprintLabel => 'Fingerprint';

  @override
  String get biometricLabel => 'Biometric';

  @override
  String get pinLock => 'Lock with PIN';

  @override
  String get pinLockSub => 'Ask for a 4-digit PIN when the app opens';

  @override
  String openWithBio(String label) {
    return 'Open with $label';
  }

  @override
  String get verifyFailed => 'Verification failed';

  @override
  String get changePin => 'Change PIN';

  @override
  String get autoLock => 'Auto lock';

  @override
  String get immediately => 'Immediately';

  @override
  String get after30 => 'After 30 seconds';

  @override
  String get after5min => 'After 5 minutes';

  @override
  String get setNewPin => 'Choose a new PIN';

  @override
  String get reenterPin => 'Re-enter the PIN';

  @override
  String get pinsDontMatch => 'PINs didn\'t match, try again';

  @override
  String get choose4Pin => 'Choose a 4-digit PIN';

  @override
  String get appLocked => 'VISAL is locked';

  @override
  String get tooManyAttempts => 'Too many attempts. Please wait a bit.';

  @override
  String get wrongPin => 'Wrong PIN, try again';

  @override
  String get enterPin => 'Enter your PIN to continue';

  @override
  String get endPairingTitle => 'End the pairing?';

  @override
  String endPairingBody(String name) {
    return 'Your shared space with $name closes. Chat, memories and plans become unreachable for both of you and are permanently deleted after 30 days.';
  }

  @override
  String get endPairingConfirm => 'End pairing';

  @override
  String get partnerManagementTitle => 'Partner Management';

  @override
  String togetherSince(String tarih) {
    return 'On VISAL since $tarih';
  }

  @override
  String get partnerExplain =>
      'Each user can pair with one partner at a time. If you end it, you can pair again with a new invite code.';

  @override
  String get endPairingButton => 'End pairing';

  @override
  String get updateButton => 'Update';

  @override
  String get noNotificationsYet => 'No notifications yet';

  @override
  String get notificationsEmptyBody =>
      'New memories, opened capsules and upcoming special days appear here.';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get retry => 'Try again';

  @override
  String get verifyEmailTitle => 'Verify your email';

  @override
  String verifyEmailBody(String email) {
    return 'We sent a verification link to $email. You can sign in once you tap it.';
  }

  @override
  String updateReadyTitle(int n) {
    return 'New version ready · build $n';
  }

  @override
  String get later => 'Later';

  @override
  String downloadMb(int mb) {
    return 'Download ($mb MB)';
  }

  @override
  String get downloadFailed => 'Couldn\'t open the download page.';

  @override
  String get okButton => 'OK';

  @override
  String get errInvalidCredentials => 'Wrong email or password.';

  @override
  String get errEmailNotConfirmed =>
      'Your email isn\'t verified yet. Tap the link in your inbox.';

  @override
  String get errUserExists => 'An account with this email already exists.';

  @override
  String get errWeakPassword => 'Password too weak.';

  @override
  String get errRateLimit => 'Too many attempts. Please try again later.';

  @override
  String get errSamePassword =>
      'The new password can\'t be the same as the old one.';

  @override
  String get errCancelled => 'Cancelled.';

  @override
  String get errNetwork => 'Check your internet connection.';

  @override
  String get errGeneric => 'Unexpected error. Try again.';

  @override
  String get errFileTooLarge => 'File too large.';

  @override
  String get errUploadFailed => 'Upload failed. Try again.';

  @override
  String get errMediaPermission => 'Media permission denied.';

  @override
  String get errEncryptionKey => 'Encryption key not found.';

  @override
  String get errDownload => 'Couldn\'t download the media.';

  @override
  String get errAlreadyExists => 'This record already exists.';

  @override
  String get errOperationFailed => 'Operation failed. Try again.';
}
