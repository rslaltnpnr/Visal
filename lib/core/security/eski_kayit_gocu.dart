import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/supabase_providers.dart';
import '../session/session_providers.dart';
import 'e2ee_keys.dart';

/// Tek seferlik göç: eski düz metin kayıtları cihazda şifreler.
/// Çift anahtarı yoksa hiçbir şey yapmaz; tamamlanınca bir daha çalışmaz.
class EskiKayitGocu {
  EskiKayitGocu(this._ref);

  final Ref _ref;
  static const _isaret = 'eski-kayit-gocu-tamam';

  SupabaseClient get _db => _ref.read(supabaseProvider);
  SifreYardim get _sifre => _ref.read(sifreleYardimProvider);

  /// En fazla [limit] eski kaydı şifreler; kalanları sonraki turda.
  Future<void> calistir({int limit = 400}) async {
    final anahtar = await _ref.read(ciftAnahtariProvider.future);
    final cid = _ref.read(coupleIdProvider);
    final uid = _ref.read(currentUidProvider);
    if (anahtar == null || cid == null || uid == null) return;

    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_isaret) ?? false) return;

    var islenen = 0;

    // --- Mesajlar (yalnızca kendi mesajlarımız, RPC üzerinden) ---
    try {
      final satirlar = await _db
          .from('messages')
          .select('id, text')
          .eq('couple_id', cid)
          .eq('sender_id', uid)
          .not('text', 'is', null)
          .not('text', 'like', 'e2e:%')
          .limit(limit);
      for (final s in (satirlar as List)) {
        final metin = (s as Map)['text'] as String?;
        if (metin == null || metin.isEmpty) continue;
        await _db.rpc<void>('migrate_message_text', params: {
          'p_id': s['id'],
          'p_text': await _sifre.sifrele(metin),
        });
        islenen++;
      }
    } catch (_) {
      // RPC henüz kurulmamış olabilir; diğer tablolarla devam.
    }

    // --- Anılar ---
    islenen += await _tablo('memories', cid, ['title', 'description', 'location'], limit);
    // --- Etkinlikler ---
    islenen += await _tablo('events', cid, ['title', 'note', 'location'], limit);
    // --- Görevler ---
    islenen += await _tablo('tasks', cid, ['title', 'description'], limit);
    // --- Hedefler ---
    islenen += await _tablo('goals', cid, ['title'], limit);
    // --- Soru cevapları ---
    islenen += await _tablo('answers', cid, ['text'], limit);
    // --- Kapsül başlıkları ---
    islenen += await _tablo('capsules', cid, ['title'], limit);

    // Kalan iş varsa işareti koyma; bir sonraki açılışta devam eder.
    if (islenen < limit) await prefs.setBool(_isaret, true);
  }

  /// Bir tablodaki düz metin alanlarını şifreler.
  Future<int> _tablo(String tablo, String cid, List<String> alanlar, int limit) async {
    var sayi = 0;
    try {
      final satirlar = await _db.from(tablo).select('id, ${alanlar.join(", ")}').eq('couple_id', cid).limit(limit);
      for (final s in (satirlar as List)) {
        final satir = (s as Map).cast<String, dynamic>();
        final guncel = <String, dynamic>{};
        for (final alan in alanlar) {
          final deger = satir[alan];
          if (deger is String && deger.isNotEmpty && !deger.startsWith('e2e:')) {
            guncel[alan] = await _sifre.sifrele(deger);
            sayi++;
          }
        }
        if (guncel.isNotEmpty) {
          await _db.from(tablo).update(guncel).eq('id', satir['id']);
        }
      }
    } catch (_) {
      // Tablo/alan yoksa sessizce geç.
    }
    return sayi;
  }
}

final eskiKayitGocuProvider = Provider<EskiKayitGocu>((ref) => EskiKayitGocu(ref));

/// Uygulama açılınca arka planda çalışan göç.
final eskiKayitGocuCalistirProvider = FutureProvider<void>((ref) async {
  await ref.watch(eskiKayitGocuProvider).calistir();
});
