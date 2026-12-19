import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/supabase_providers.dart';
import '../../../core/session/session_providers.dart';

class Basarim {
  const Basarim({required this.ad, required this.simge, required this.kazanildi, required this.ipucu});

  final String ad;
  final String simge;
  final bool kazanildi;
  final String ipucu;
}

class BasarimOzet {
  const BasarimOzet(this.liste);

  final List<Basarim> liste;
  int get kazanilan => liste.where((b) => b.kazanildi).length;
}

/// Çiftin kilometre taşları: yalnızca sayılar ve ilk tarihler okunur
/// (içerik E2EE olduğu için metin okunmaz).
final basarimlarProvider = FutureProvider.autoDispose<BasarimOzet?>((ref) async {
  final db = ref.watch(supabaseProvider);
  final cid = ref.watch(coupleIdProvider);
  final couple = ref.watch(coupleProvider).value;
  if (cid == null) return null;

  Future<int> say(String tablo) async {
    try {
      final s = await db.from(tablo).select('id').eq('couple_id', cid).count(CountOption.exact);
      return s.count;
    } catch (_) {
      return 0;
    }
  }

  final sayilar = await Future.wait([
    say('messages'),
    say('memories'),
    say('capsules'),
    say('answers'),
  ]);
  final mesaj = sayilar[0];
  final ani = sayilar[1];
  final kapsul = sayilar[2];
  final cevap = sayilar[3];

  final bas = couple?.relationshipStartDate;
  final gun = bas == null ? 0 : DateTime.now().difference(bas).inDays;

  final liste = [
    Basarim(ad: 'İlk kıvılcım', simge: '✦', kazanildi: mesaj >= 1, ipucu: 'İlk mesajı gönder'),
    Basarim(ad: '100 mesaj', simge: '💬', kazanildi: mesaj >= 100, ipucu: '100 mesaj'),
    Basarim(ad: '1000 mesaj', simge: '⌘', kazanildi: mesaj >= 1000, ipucu: '1000 mesaj'),
    Basarim(ad: 'İlk anı', simge: '◈', kazanildi: ani >= 1, ipucu: 'İlk anıyı ekle'),
    Basarim(ad: '10 anı', simge: '▣', kazanildi: ani >= 10, ipucu: '10 anı'),
    Basarim(ad: 'İlk kapsül', simge: '⧗', kazanildi: kapsul >= 1, ipucu: 'İlk kapsülü kilitle'),
    Basarim(ad: 'Meraklı çift', simge: '?', kazanildi: cevap >= 10, ipucu: '10 soru cevabı'),
    Basarim(ad: '1 ay', simge: '☾', kazanildi: gun >= 30, ipucu: '30 gün birlikte'),
    Basarim(ad: '1 yıl', simge: '♡', kazanildi: gun >= 365, ipucu: '365 gün birlikte'),
  ];

  return BasarimOzet(liste);
});
