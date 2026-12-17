import 'dart:ui' as ui;

import 'package:cryptography/cryptography.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../security/e2ee_service.dart';

/// Şifreli görseli indirip cihazda çözen ImageProvider.
///
/// Sunucudan gelen veri şifreli olduğu için önce çözülür, sonra Flutter'ın
/// görüntü çözücüsüne verilir. Anahtar cihazda kalır; ağdan yalnızca şifreli
/// baytlar geçer.
class SifreliGorsel extends ImageProvider<SifreliGorsel> {
  SifreliGorsel(this.url, this.anahtar);

  final String url;
  final SecretKey anahtar;

  @override
  Future<SifreliGorsel> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture<SifreliGorsel>(this);

  @override
  ImageStreamCompleter loadImage(SifreliGorsel key, ImageDecoderCallback decode) {
    return MultiFrameImageStreamCompleter(
      codec: _yukle(decode),
      scale: 1,
      debugLabel: url,
    );
  }

  Future<ui.Codec> _yukle(ImageDecoderCallback decode) async {
    final yanit = await http.get(Uri.parse(url));
    if (yanit.statusCode != 200) {
      throw Exception('Görsel indirilemedi (${yanit.statusCode}).');
    }
    final cozulmus = await E2eeService().baytCoz(yanit.bodyBytes, anahtar);
    return decode(await ui.ImmutableBuffer.fromUint8List(cozulmus));
  }

  // Aynı URL aynı görseldir; anahtar çift başına sabittir.
  @override
  bool operator ==(Object other) => other is SifreliGorsel && other.url == url;

  @override
  int get hashCode => url.hashCode;
}
