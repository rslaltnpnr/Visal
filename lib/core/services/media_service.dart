import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:fc_native_video_thumbnail/fc_native_video_thumbnail.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:video_player/video_player.dart';

import '../utils/failure.dart';
import '../security/e2ee_service.dart';
import '../security/e2ee_keys.dart';
import 'supabase_providers.dart';

enum MediaKind { image, video, audio, file }

/// Cihazdan seçilmiş, henüz yüklenmemiş medya.
class PickedMedia {
  const PickedMedia({
    required this.path,
    required this.kind,
    required this.name,
    this.mime,
    this.duration,
  });

  final String path;
  final MediaKind kind;
  final String name;
  final String? mime;
  final Duration? duration;
}

/// Storage'a yüklenmiş medya. Firestore belgelerinde bu harita saklanır.
class UploadedMedia {
  const UploadedMedia({
    required this.url,
    required this.path,
    required this.kind,
    this.thumbUrl,
    this.width,
    this.height,
    this.durationMs,
    this.size,
    this.name,
    this.mime,
  });

  final String url;
  final String path;
  final MediaKind kind;
  final String? thumbUrl;
  final int? width;
  final int? height;
  final int? durationMs;
  final int? size;
  final String? name;
  final String? mime;

  double? get aspectRatio =>
      (width != null && height != null && height! > 0) ? width! / height! : null;

  Map<String, dynamic> toMap() => {
        'url': url,
        'path': path,
        'type': kind.name,
        if (thumbUrl != null) 'thumbUrl': thumbUrl,
        if (width != null) 'width': width,
        if (height != null) 'height': height,
        if (durationMs != null) 'durationMs': durationMs,
        if (size != null) 'size': size,
        if (name != null) 'name': name,
        if (mime != null) 'mime': mime,
      };

  factory UploadedMedia.fromMap(Map<String, dynamic> m) => UploadedMedia(
        url: m['url'] as String? ?? '',
        path: m['path'] as String? ?? '',
        kind: MediaKind.values.firstWhere(
          (k) => k.name == m['type'],
          orElse: () => MediaKind.file,
        ),
        thumbUrl: m['thumbUrl'] as String?,
        width: (m['width'] as num?)?.toInt(),
        height: (m['height'] as num?)?.toInt(),
        durationMs: (m['durationMs'] as num?)?.toInt(),
        size: (m['size'] as num?)?.toInt(),
        name: m['name'] as String?,
        mime: m['mime'] as String?,
      );
}

final mediaServiceProvider = Provider<MediaService>((ref) {
  final supabase = ref.watch(supabaseProvider);
  return MediaService(
    supabase.storage,
    R2Signer(supabase),
    anahtar: () => ref.read(ciftAnahtariProvider.future),
  );
});

/// R2 referansını (visal-r2://...) oynatılabilir imzalı URL'ye çevirir.
/// Normal URL'ler olduğu gibi döner.
final mediaUrlProvider = FutureProvider.autoDispose.family<String, String>((ref, raw) async {
  return ref.watch(mediaServiceProvider).resolveUrl(raw);
});

/// Şifreli medyayı çözüp yerel dosya yolunu verir (video/ses oynatıcıları için).
final mediaFileProvider = FutureProvider.autoDispose.family<String, String>((ref, raw) async {
  return ref.watch(mediaServiceProvider).cozulmusDosya(raw);
});

// ---------- R2 yardımcıları ----------

/// R2 anahtarını saklayan referans biçimi: `visal-r2://r2/<anahtar>`
const r2Sema = 'visal-r2';

/// Uçtan uca şifrelenmiş medya referansı: `visal-e2e://r2/<anahtar>`
const e2eSema = 'visal-e2e';

bool isR2Ref(String? deger) =>
    deger != null && (deger.startsWith('$r2Sema://') || deger.startsWith('$e2eSema://'));

bool isE2eRef(String? deger) => deger != null && deger.startsWith('$e2eSema://');

String r2Key(String ref) => Uri.parse(ref).path.substring(1);

/// Supabase Edge Function 'r2-sign' üzerinden R2 işlemleri.
/// Anahtarlar uygulamada tutulmaz; imzalama sunucuda yapılır.
class R2Signer {
  R2Signer(this._client);

  final SupabaseClient _client;

  Future<Uri> presign({required String action, required String key, int ttl = 900}) async {
    final yanit = await _client.functions.invoke(
      'r2-sign',
      body: {'action': action, 'key': key, 'ttl': ttl},
    );
    final veri = yanit.data;
    if (yanit.status >= 400 || veri is! Map || veri['url'] == null) {
      throw const AppFailure('Medya izni alınamadı.', code: 'medya_izni');
    }
    return Uri.parse(veri['url'] as String);
  }

  Future<void> yukle({
    required String key,
    required List<int> bytes,
    required String contentType,
    void Function(double)? onProgress,
  }) async {
    final url = await presign(action: 'put', key: key);
    final istek = http.StreamedRequest('PUT', url)
      ..headers['Content-Type'] = contentType
      ..contentLength = bytes.length;
    final istemci = http.Client();
    final yanitGelecek = istemci.send(istek);
    const parca = 64 * 1024;
    for (var i = 0; i < bytes.length; i += parca) {
      final son = (i + parca < bytes.length) ? i + parca : bytes.length;
      istek.sink.add(bytes.sublist(i, son));
      onProgress?.call(son / bytes.length);
    }
    await istek.sink.close();
    final yanit = await yanitGelecek;
    istemci.close();
    if (yanit.statusCode >= 300) {
      throw AppFailure('Yükleme başarısız (${yanit.statusCode}).', code: 'dosya_yukleme');
    }
  }

  Future<List<String>> listele(String prefix) async {
    final yanit = await _client.functions.invoke('r2-sign', body: {'action': 'list', 'key': prefix});
    final veri = yanit.data;
    if (yanit.status >= 400 || veri is! Map) return const [];
    return ((veri['keys'] as List?) ?? const []).cast<String>();
  }

  Future<void> sil(String key) async {
    final url = await presign(action: 'delete', key: key);
    await http.delete(url);
  }
}

/// Dosyalar Supabase Storage'da özel (private) kovalarda tutulur. Görüntüleme
/// için Storage erişim kurallarından geçen uzun ömürlü imzalı bağlantı üretilir
/// ve kayda yazılır; kapsül dosyaları ise yalnızca yol olarak saklanır ve
/// açılma zamanında imzalanır.
class MediaService {
  MediaService(this._storage, this._r2, {E2eeService? e2ee, this._anahtar}) : _e2ee = e2ee ?? E2eeService();

  final SupabaseStorageClient _storage;
  final R2Signer _r2;
  final E2eeService _e2ee;

  /// Çift anahtarını verir; anahtar yoksa null döner (o zaman şifreleme yapılmaz).
  final Future<SecretKey?> Function()? _anahtar;

  static const mediaBucket = 'media';
  static const avatarBucket = 'avatars';
  static const _longLived = 60 * 60 * 24 * 365 * 10; // 10 yıl
  final _picker = ImagePicker();
  static const _uuid = Uuid();

  static const maxImageSide = 2048;
  static const thumbSide = 480;
  static const maxVideoBytes = 100 * 1024 * 1024;
  static const maxFileBytes = 50 * 1024 * 1024;

  /// Mantıksal yol -> R2 anahtarı (Supabase bucket yapısını taklit eder).
  static String _r2Key(String bucket, String path) =>
      bucket == avatarBucket ? 'avatars/$path' : 'media/$path';

  /// visal-r2:// referansını imzalı URL'ye çevirir; diğer değerleri aynen döndürür.
  Future<String> resolveUrl(String raw) async {
    if (!isR2Ref(raw)) return raw;
    final url = await _r2.presign(action: 'get', key: r2Key(raw), ttl: 3600);
    return url.toString();
  }

  // ---------- Seçim ----------

  Future<PickedMedia?> pickImage({ImageSource source = ImageSource.gallery}) async {
    final x = await _picker.pickImage(source: source, requestFullMetadata: false);
    if (x == null) return null;
    return PickedMedia(path: x.path, kind: MediaKind.image, name: x.name);
  }

  Future<List<PickedMedia>> pickMultiMedia({int limit = 10}) async {
    final list = await _picker.pickMultipleMedia(limit: limit, requestFullMetadata: false);
    return list
        .map((x) => PickedMedia(
              path: x.path,
              kind: _isVideo(x.path) ? MediaKind.video : MediaKind.image,
              name: x.name,
            ))
        .toList();
  }

  Future<PickedMedia?> pickVideo({ImageSource source = ImageSource.gallery}) async {
    final x = await _picker.pickVideo(
      source: source,
      maxDuration: const Duration(minutes: 5),
    );
    if (x == null) return null;
    return PickedMedia(path: x.path, kind: MediaKind.video, name: x.name);
  }

  /// Android'de Storage Access Framework, iOS'ta UIDocumentPicker kullanır;
  /// ek depolama izni gerektirmez.
  Future<PickedMedia?> pickFile() async {
    final f = await FilePicker.pickFile();
    final path = f?.path;
    if (f == null || path == null) return null;
    final size = await File(path).length();
    if (size > maxFileBytes) {
      throw const AppFailure('Dosya 50 MB\'dan büyük olamaz.', code: 'dosya_buyuk');
    }
    return PickedMedia(path: path, kind: MediaKind.file, name: f.name);
  }

  static bool _isVideo(String path) {
    final ext = p.extension(path).toLowerCase();
    return const ['.mp4', '.mov', '.m4v', '.3gp', '.webm', '.mkv'].contains(ext);
  }

  // ---------- İşleme + yükleme ----------

  /// [folder] örn. `couples/{coupleId}/chat/{messageId}`
  Future<UploadedMedia> upload(
    PickedMedia media, {
    required String folder,
    String bucket = mediaBucket,
    void Function(double progress)? onProgress,
  }) async {
    try {
      return switch (media.kind) {
        MediaKind.image => await _uploadImage(media, folder, bucket, onProgress),
        MediaKind.video => await _uploadVideo(media, folder, bucket, onProgress),
        MediaKind.audio => await _uploadRaw(media, folder, bucket, onProgress, mime: 'audio/mp4'),
        MediaKind.file => await _uploadRaw(media, folder, bucket, onProgress),
      };
    } catch (e) {
      throw AppFailure.from(e);
    }
  }

  Future<UploadedMedia> _uploadImage(
    PickedMedia media,
    String folder,
    String bucket,
    void Function(double)? onProgress,
  ) async {
    final id = _uuid.v4();
    final full = await FlutterImageCompress.compressWithFile(
      media.path,
      minWidth: maxImageSide,
      minHeight: maxImageSide,
      quality: 84,
      format: CompressFormat.jpeg,
      keepExif: false,
    );
    final thumb = await FlutterImageCompress.compressWithFile(
      media.path,
      minWidth: thumbSide,
      minHeight: thumbSide,
      quality: 72,
      format: CompressFormat.jpeg,
    );
    final bytes = full ?? await File(media.path).readAsBytes();
    final dims = await _dimensions(bytes);

    final path = '$folder/$id.jpg';
    final url = await _putData(bucket, bytes, path, 'image/jpeg', (v) => onProgress?.call(v * 0.9));
    String? thumbUrl;
    if (thumb != null) {
      thumbUrl = await _putData(bucket, thumb, '$folder/${id}_thumb.jpg', 'image/jpeg', null);
    }
    onProgress?.call(1);
    return UploadedMedia(
      url: url,
      path: path,
      kind: MediaKind.image,
      thumbUrl: thumbUrl,
      width: dims?.width.toInt(),
      height: dims?.height.toInt(),
      size: bytes.length,
      mime: 'image/jpeg',
      name: media.name,
    );
  }

  Future<UploadedMedia> _uploadVideo(
    PickedMedia media,
    String folder,
    String bucket,
    void Function(double)? onProgress,
  ) async {
    final file = File(media.path);
    final size = await file.length();
    if (size > maxVideoBytes) {
      throw const AppFailure('Video 100 MB\'dan büyük olamaz.', code: 'dosya_buyuk');
    }
    final id = _uuid.v4();
    final ext = p.extension(media.path).toLowerCase();
    final mime = ext == '.mov' ? 'video/quicktime' : 'video/mp4';

    Uint8List? thumb;
    Size? dims;
    Duration? duration;
    try {
      thumb = await FcNativeVideoThumbnail().saveThumbnailToBytes(
        srcFile: media.path,
        width: thumbSide,
        height: thumbSide,
        format: 'jpeg',
        quality: 72,
      );
      final controller = VideoPlayerController.file(file);
      await controller.initialize();
      dims = controller.value.size;
      duration = controller.value.duration;
      await controller.dispose();
    } catch (_) {
      // Küçük resim üretilemese de yükleme devam eder.
    }

    final path = '$folder/$id${ext.isEmpty ? '.mp4' : ext}';
    final url = await _putFile(bucket, file, path, mime, (v) => onProgress?.call(v * 0.95));
    String? thumbUrl;
    if (thumb != null) {
      thumbUrl = await _putData(bucket, thumb, '$folder/${id}_thumb.jpg', 'image/jpeg', null);
    }
    onProgress?.call(1);
    return UploadedMedia(
      url: url,
      path: path,
      kind: MediaKind.video,
      thumbUrl: thumbUrl,
      width: dims?.width.toInt(),
      height: dims?.height.toInt(),
      durationMs: duration?.inMilliseconds,
      size: size,
      mime: mime,
      name: media.name,
    );
  }

  Future<UploadedMedia> _uploadRaw(
    PickedMedia media,
    String folder,
    String bucket,
    void Function(double)? onProgress, {
    String? mime,
  }) async {
    final file = File(media.path);
    final size = await file.length();
    final ext = p.extension(media.name).toLowerCase();
    final safeName = '${_uuid.v4()}$ext';
    final contentType = mime ?? media.mime ?? _mimeFor(ext);
    final path = '$folder/$safeName';
    final url = await _putFile(bucket, file, path, contentType, onProgress);
    return UploadedMedia(
      url: url,
      path: path,
      kind: media.kind,
      size: size,
      name: media.name,
      mime: contentType,
      durationMs: media.duration?.inMilliseconds,
    );
  }

  Future<String> _putData(
    String bucket,
    Uint8List data,
    String path,
    String contentType,
    void Function(double)? onProgress,
  ) async {
    onProgress?.call(0.05);
    final key = _r2Key(bucket, path);
    try {
      // Çift anahtarı varsa içerik cihazda şifrelenir; sunucu okuyamaz.
      final anahtar = await _anahtar?.call();
      final govde = anahtar != null ? await _e2ee.baytSifrele(data, anahtar) : data;
      final sema = anahtar != null ? e2eSema : r2Sema;
      await _r2.yukle(key: key, bytes: govde, contentType: contentType, onProgress: onProgress);
      onProgress?.call(1);
      return '$sema://r2/$key';
    } catch (_) {
      // R2'ye ulaşılamazsa Supabase Storage'a düş - uygulama çalışmaya devam etsin.
      await _storage.from(bucket).uploadBinary(path, data, fileOptions: _options(contentType));
      onProgress?.call(1);
      return _storage.from(bucket).createSignedUrl(path, _longLived);
    }
  }

  Future<String> _putFile(
    String bucket,
    File file,
    String path,
    String contentType,
    void Function(double)? onProgress,
  ) async {
    onProgress?.call(0.05);
    final key = _r2Key(bucket, path);
    try {
      final ham = await file.readAsBytes();
      final anahtar = await _anahtar?.call();
      final govde = anahtar != null ? await _e2ee.baytSifrele(ham, anahtar) : ham;
      final sema = anahtar != null ? e2eSema : r2Sema;
      await _r2.yukle(key: key, bytes: govde, contentType: contentType, onProgress: onProgress);
      onProgress?.call(1);
      return '$sema://r2/$key';
    } catch (_) {
      await _storage.from(bucket).upload(path, file, fileOptions: _options(contentType));
      onProgress?.call(1);
      return _storage.from(bucket).createSignedUrl(path, _longLived);
    }
  }

  /// Şifreli medyayı indirip cihazda çözerek geçici dosyaya yazar.
  /// Video/ses oynatıcıları yerel dosya ister. Şifreli değilse imzalı URL döner.
  Future<String> cozulmusDosya(String ref) async {
    if (!isE2eRef(ref)) return resolveUrl(ref);
    final anahtar = await _anahtar?.call();
    if (anahtar == null) throw const AppFailure('Şifreleme anahtarı bulunamadı.', code: 'anahtar_yok');
    final url = await _r2.presign(action: 'get', key: r2Key(ref), ttl: 600);
    final yanit = await http.get(url);
    if (yanit.statusCode != 200) throw AppFailure('Medya indirilemedi (${yanit.statusCode}).', code: 'indirme');
    final acik = await _e2ee.baytCoz(yanit.bodyBytes, anahtar);
    final klasor = await getTemporaryDirectory();
    final dosya = File(p.join(
      klasor.path,
      'e2e_${DateTime.now().microsecondsSinceEpoch}${p.extension(r2Key(ref))}',
    ));
    await dosya.writeAsBytes(acik, flush: true);
    return dosya.path;
  }

  /// Yalnızca yol saklanan içerikler (kapsüller) için: indirme URL'si
  /// istenmez, erişim anında kurallara göre alınır.
  Future<String> uploadPrivate(
    PickedMedia media, {
    required String folder,
    void Function(double)? onProgress,
  }) async {
    try {
      final ext = p.extension(media.path).toLowerCase();
      Uint8List? data;
      if (media.kind == MediaKind.image) {
        data = await FlutterImageCompress.compressWithFile(
          media.path,
          minWidth: maxImageSide,
          minHeight: maxImageSide,
          quality: 84,
        );
      }
      final path = '$folder/${_uuid.v4()}${data != null ? '.jpg' : ext}';
      onProgress?.call(0.05);
      // Çift anahtarı varsa kapsül içeriği de cihazda şifrelenir.
      final anahtar = await _anahtar?.call();
      if (data != null) {
        final govde = anahtar != null ? await _e2ee.baytSifrele(data, anahtar) : data;
        await _storage.from(mediaBucket).uploadBinary(path, govde, fileOptions: _options('image/jpeg'));
      } else {
        var bayt = await File(media.path).readAsBytes();
        if (anahtar != null) bayt = await _e2ee.baytSifrele(bayt, anahtar);
        await _storage.from(mediaBucket).uploadBinary(path, bayt, fileOptions: _options(_mimeFor(ext, media.kind)));
      }
      onProgress?.call(1);
      return path;
    } catch (e) {
      throw AppFailure.from(e);
    }
  }

  /// Verilen URL'den medyayı indirir, çift anahtarı varsa cihazda çözer ve
  /// geçici dosya yolu verir (kapsül medyası gibi imzalı URL ile gelen içerik).
  Future<String> cozulmusDosyaFromUrl(String url, {String uzanti = ''}) async {
    final yanit = await http.get(Uri.parse(url));
    if (yanit.statusCode != 200) throw AppFailure('Medya indirilemedi (${yanit.statusCode}).', code: 'indirme');
    final anahtar = await _anahtar?.call();
    final bayt = anahtar == null ? yanit.bodyBytes : await _e2ee.baytCoz(yanit.bodyBytes, anahtar);
    final klasor = await getTemporaryDirectory();
    final dosya = File(p.join(klasor.path, 'medya_${DateTime.now().microsecondsSinceEpoch}$uzanti'));
    await dosya.writeAsBytes(bayt, flush: true);
    return dosya.path;
  }

  /// Kısa ömürlü imzalı bağlantı (erişim kuralları o an kontrol edilir).
  Future<String> signedUrl(String path, {int seconds = 3600}) =>
      _storage.from(mediaBucket).createSignedUrl(path, seconds);

  Future<void> deletePaths(Iterable<String> paths, {String bucket = mediaBucket}) async {
    final list = paths.where((e) => e.isNotEmpty).toList();
    if (list.isEmpty) return;
    try {
      await _storage.from(bucket).remove(list);
    } catch (_) {}
    for (final path in list) {
      try {
        await _r2.sil(_r2Key(bucket, path));
      } catch (_) {}
    }
  }

  /// Bir klasördeki tüm dosyaları (alt klasörler dahil) siler.
  Future<void> deleteFolder(String folder, {String bucket = mediaBucket}) async {
    try {
      final items = await _storage.from(bucket).list(path: folder);
      final files = <String>[];
      for (final item in items) {
        final full = '$folder/${item.name}';
        if (item.id == null) {
          await deleteFolder(full, bucket: bucket);
        } else {
          files.add(full);
        }
      }
      await deletePaths(files, bucket: bucket);
    } catch (_) {}
    // R2 tarafındaki karşılığı da temizle.
    try {
      final keys = await _r2.listele('${_r2Key(bucket, folder)}/');
      for (final k in keys) {
        await _r2.sil(k);
      }
    } catch (_) {}
  }

  /// Bir klasördeki R2 nesnelerini siler; [koru] alt klasörü hariç tutulur
  /// (ör. yeni avatar klasörü). Supabase Storage'a dokunmaz.
  Future<void> r2EskiTemizle(String klasor, {required String koru, String bucket = mediaBucket}) async {
    try {
      final kok = '${_r2Key(bucket, klasor)}/';
      final sakla = '${_r2Key(bucket, koru)}/';
      final keys = await _r2.listele(kok);
      for (final k in keys) {
        if (!k.startsWith(sakla)) await _r2.sil(k);
      }
    } catch (_) {}
  }

  FileOptions _options(String contentType) =>
      FileOptions(contentType: contentType, cacheControl: '31536000', upsert: false);

  Future<Size?> _dimensions(Uint8List bytes) async {
    try {
      final image = await decodeImageFromList(bytes);
      final size = Size(image.width.toDouble(), image.height.toDouble());
      image.dispose();
      return size;
    } catch (_) {
      return null;
    }
  }

  static String _mimeFor(String ext, [MediaKind? kind]) => switch (ext) {
        '.jpg' || '.jpeg' => 'image/jpeg',
        '.png' => 'image/png',
        '.heic' => 'image/heic',
        '.gif' => 'image/gif',
        '.mp4' => 'video/mp4',
        '.mov' => 'video/quicktime',
        '.m4a' || '.aac' => 'audio/mp4',
        '.mp3' => 'audio/mpeg',
        '.pdf' => 'application/pdf',
        '.doc' => 'application/msword',
        '.docx' =>
          'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
        '.txt' => 'text/plain',
        '.zip' => 'application/zip',
        _ => kind == MediaKind.audio ? 'audio/mp4' : 'application/octet-stream',
      };

  /// Ses kaydı için geçici dosya yolu.
  static Future<String> tempAudioPath() async {
    final dir = await getTemporaryDirectory();
    return p.join(dir.path, 'visal_voice_${DateTime.now().millisecondsSinceEpoch}.m4a');
  }
}
