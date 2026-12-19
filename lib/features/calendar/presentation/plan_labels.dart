import '../../../../l10n/gen/app_localizations.dart';
import '../domain/plan_models.dart';

/// Enum etiketlerinin dile göre karşılıkları.

String eventCategoryLabel(AppLocalizations l, EventCategory c) => switch (c) {
      EventCategory.special => l.catSpecial,
      EventCategory.date => l.catDate,
      EventCategory.activity => l.catActivity,
      EventCategory.travel => l.catTravel,
      EventCategory.home => l.catHome,
      EventCategory.birthday => l.catBirthday,
      EventCategory.anniversary => l.catAnniversary,
    };

String repeatRuleLabel(AppLocalizations l, RepeatRule r) => switch (r) {
      RepeatRule.none => l.repeatNone,
      RepeatRule.daily => l.repeatDaily,
      RepeatRule.weekly => l.repeatWeekly,
      RepeatRule.monthly => l.repeatMonthly,
      RepeatRule.yearly => l.repeatYearly,
    };

String reminderLabel(AppLocalizations l, int? dakika) => switch (dakika) {
      null => l.reminderNone,
      0 => l.reminderNow,
      15 => l.reminder15,
      60 => l.reminder60,
      1440 => l.reminder1440,
      10080 => l.reminder10080,
      _ => l.reminderNone,
    };
