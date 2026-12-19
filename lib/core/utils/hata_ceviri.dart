import '../../l10n/gen/app_localizations.dart';
import 'failure.dart';

/// Hata kodunu dile göre mesaja çevirir.
/// Tanınmayan kodlarda `AppFailure`'ın kendi mesajı gösterilir
/// (ör. sunucu fonksiyonlarının Türkçe açıklamaları).
String hataMesaji(AppLocalizations l, Object error) {
  final f = AppFailure.from(error);
  return switch (f.code) {
    'invalid_credentials' => l.errInvalidCredentials,
    'email_not_confirmed' => l.errEmailNotConfirmed,
    'user_already_exists' => l.errUserExists,
    'weak_password' => l.errWeakPassword,
    'over_email_send_rate_limit' || 'over_request_rate_limit' || '429' => l.errRateLimit,
    'same_password' => l.errSamePassword,
    'cancelled' => l.errCancelled,
    'ag' => l.errNetwork,
    'genel' => l.errGeneric,
    'dosya_buyuk' => l.errFileTooLarge,
    'dosya_yukleme' => l.errUploadFailed,
    '23505' => l.errAlreadyExists,
    'islem' => l.errOperationFailed,
    'medya_izni' => l.errMediaPermission,
    'anahtar_yok' => l.errEncryptionKey,
    'indirme' => l.errDownload,
    _ => f.message,
  };
}
