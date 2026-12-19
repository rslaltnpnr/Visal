import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/message.dart';

/// Sevgi mesajı türünün ekranda gösterilecek etiketi (dile göre).
String loveLabel(AppLocalizations l, LoveKind k) => switch (k) {
      LoveKind.love => l.loveLove,
      LoveKind.miss => l.loveMiss,
      LoveKind.home => l.loveHome,
      LoveKind.coffee => l.loveCoffee,
      LoveKind.call => l.loveCall,
      LoveKind.kiss => l.loveKiss,
    };
