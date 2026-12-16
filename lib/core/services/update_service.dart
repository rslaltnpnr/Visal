import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';

/// GitHub Releases üzerinden yeni APK sürümü olup olmadığını kontrol eder.
/// Uygulama mağazada olmadığı için güncelleme bu yolla duyurulur.
class UpdateService {
  static const _repo = 'rslaltnpnr/Visal';

  /// Yeni sürüm varsa en yenisini döner, yoksa null.
  Future<SurumBilgi?> kontrol() async {
    final bilgi = await PackageInfo.fromPlatform();
    final mevcut = [..._sayilar(bilgi.version), int.tryParse(bilgi.buildNumber) ?? 0];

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
      final surum = parcalar.first.replaceAll('-', '');
      final build = int.tryParse(parcalar.length > 1 ? parcalar[1] : '') ?? 0;
      final aday = [..._sayilar(surum), build];

      if (_buyuk(aday, mevcut) && (enIyi == null || _buyuk(aday, enIyi.sayilar))) {
        enIyi = SurumBilgi(
          etiket: s['tag_name'] as String? ?? '',
          notlar: (s['body'] as String? ?? '').trim(),
          apkUrl: apk['browser_download_url'] as String,
          boyutMb: (((apk['size'] as num?) ?? 0) / 1024 / 1024).round(),
          sayilar: aday,
        );
      }
    }
    return enIyi;
  }

  List<int> _sayilar(String s) {
    final p = s
        .split('.')
        .map((x) => int.tryParse(x.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0)
        .toList();
    while (p.length < 3) {
      p.add(0);
    }
    return p;
  }

  bool _buyuk(List<int> a, List<int> b) {
    final n = a.length < b.length ? a.length : b.length;
    for (var i = 0; i < n; i++) {
      if (a[i] != b[i]) return a[i] > b[i];
    }
    return a.length > b.length;
  }
}

class SurumBilgi {
  const SurumBilgi({
    required this.etiket,
    required this.notlar,
    required this.apkUrl,
    required this.boyutMb,
    required this.sayilar,
  });

  final String etiket;
  final String notlar;
  final String apkUrl;
  final int boyutMb;
  final List<int> sayilar;
}

final updateServiceProvider = Provider<UpdateService>((ref) => UpdateService());
