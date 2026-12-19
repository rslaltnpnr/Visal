import '../../../../l10n/gen/app_localizations.dart';
import '../domain/question_bank.dart';

/// Soru kategorisinin dile göre etiketi.
String questionCategoryLabel(AppLocalizations l, QuestionCategory c) => switch (c) {
      QuestionCategory.romantic => l.qcatRomantic,
      QuestionCategory.fun => l.qcatFun,
      QuestionCategory.past => l.qcatPast,
      QuestionCategory.future => l.qcatFuture,
      QuestionCategory.dreams => l.qcatDreams,
      QuestionCategory.relationship => l.qcatRelationship,
      QuestionCategory.travel => l.qcatTravel,
      QuestionCategory.film => l.qcatFilm,
      QuestionCategory.music => l.qcatMusic,
      QuestionCategory.knowEachOther => l.qcatKnow,
    };
