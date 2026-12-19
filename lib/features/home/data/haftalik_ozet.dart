import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/supabase_providers.dart';
import '../../../core/session/session_providers.dart';

class HaftalikOzet {
  const HaftalikOzet({required this.mesaj, required this.ani, required this.plan});

  final int mesaj;
  final int ani;
  final int plan;

  int get toplam => mesaj + ani + plan;
  bool get bos => toplam == 0;
}

/// Pazartesi'den bu yana çiftin hareketi: mesaj, anı ve plan sayısı.
/// Yalnızca satır sayılır; içerik E2EE olduğu için metin okunmaz.
final haftalikOzetProvider = FutureProvider.autoDispose<HaftalikOzet?>((ref) async {
  final db = ref.watch(supabaseProvider);
  final cid = ref.watch(coupleIdProvider);
  if (cid == null) return null;

  final simdi = DateTime.now();
  final pazartesi = DateTime(simdi.year, simdi.month, simdi.day - (simdi.weekday - 1));
  final baslangic = dbTs(pazartesi);

  Future<int> say(String tablo) async {
    try {
      final sonuc = await db
          .from(tablo)
          .select('id')
          .eq('couple_id', cid)
          .gte('created_at', baslangic)
          .count(CountOption.exact);
      return sonuc.count;
    } catch (_) {
      return 0;
    }
  }

  final sonuc = await Future.wait([say('messages'), say('memories'), say('events')]);
  return HaftalikOzet(mesaj: sonuc[0], ani: sonuc[1], plan: sonuc[2]);
});
