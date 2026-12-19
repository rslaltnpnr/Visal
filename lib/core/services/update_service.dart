import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// GitHub Releases üzerinden yeni APK sürümü olup olmadığını kontrol eder.
/// Uygulama mağazada olmadığı için güncelleme bu yolla duyurulur.
class UpdateService {
  static const _repo = 'rslaltnpnr/Visal';

  /// Yeni sürüm varsa en yenisini döner, yoksa null.
  /// Sıralama build numarasına göredir: sürüm adları (1.0.0 / 1.0.2) tutarsız
  /// olabiliyor ama build numarası her derlemede artar.
  Future<SurumBilgi?> kontrol() async {
    final bilgi = await PackageInfo.fromPlatform();
    final mevcutBuild = int.tryParse(bilgi.buildNumber) ?? 0;

    final yanit = await http
        .get(
          Uri.parse('https://api.github.com/repos/$_repo/releases?per_page=30'),
          headers: const {'Accept': 'application/vnd.github+json'},
        )
        .timeout(const Duration(seconds: 12));
    if (yanit.statusCode != 200) return null;

    SurumBilgi? enIyi;
    for (final ham in (jsonDecode(yanit.body) as List)) {
      final s = ham as Map<String, dynamic>;
      if (s['draft'] == true) continue;
      final apklar = ((s['assets'] as List?) ?? const [])
          .cast<Map<String, dynamic>>()
          .where((a) => (a['name'] as String? ?? '').endsWith('.apk'))
          .toList();
      if (apklar.isEmpty) continue;
      final apk = apklar.first;

      final etiket = (s['tag_name'] as String? ?? '').replaceFirst(RegExp(r'^v'), '');
      final parcalar = etiket.split('build');
      final build = int.tryParse(parcalar.length > 1 ? parcalar[1] : '') ?? 0;

      if (build > mevcutBuild && (enIyi == null || build > enIyi.build)) {
        enIyi = SurumBilgi(
          etiket: s['tag_name'] as String? ?? '',
          notlar: (s['body'] as String? ?? '').trim(),
          apkUrl: apk['browser_download_url'] as String,
          boyutMb: (((apk['size'] as num?) ?? 0) / 1024 / 1024).round(),
          build: build,
        );
      }
    }
    return enIyi;
  }
}

class SurumBilgi {
  const SurumBilgi({
    required this.etiket,
    required this.notlar,
    required this.apkUrl,
    required this.boyutMb,
    required this.build,
  });

  final String etiket;
  final String notlar;
  final String apkUrl;
  final int boyutMb;
  final int build;
}

final updateServiceProvider = Provider<UpdateService>((ref) => UpdateService());

/// Uygulamanın sürüm bilgisi (Ayarlar ekranında gösterilir).
final uygulamaSurumuProvider = FutureProvider<PackageInfo>((ref) => PackageInfo.fromPlatform());

/// Ana ekranda gösterilen sessiz güncelleme kontrolü.
/// Günde en fazla bir kez çalışır; kullanıcı bir sürümü kapattıysa
/// sonraki sürüme kadar tekrar göstermez.
final guncellemeProvider = FutureProvider.autoDispose<SurumBilgi?>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  final simdi = DateTime.now().millisecondsSinceEpoch;
  final son = prefs.getInt('guncelleme-son-kontrol') ?? 0;
  if (simdi - son < const Duration(hours: 12).inMilliseconds) return null;
  await prefs.setInt('guncelleme-son-kontrol', simdi);
  try {
    final bilgi = await ref.watch(updateServiceProvider).kontrol();
    if (bilgi == null) return null;
    final yoksayilan = prefs.getInt('guncelleme-yoksay') ?? 0;
    return bilgi.build > yoksayilan ? bilgi : null;
  } catch (_) {
    return null;
  }
});
