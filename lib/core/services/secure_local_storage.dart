import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Oturum jetonlarını düz SharedPreferences yerine şifreli depoda tutar.
/// Eski sürümden kalan oturum ilk açılışta sessizce şifreli depoya taşınır,
/// böylece kullanıcı yeniden giriş yapmak zorunda kalmaz.
class SecureLocalStorage extends LocalStorage {
  SecureLocalStorage({required this.persistSessionKey, FlutterSecureStorage? depo})
      : _depo = depo ?? const FlutterSecureStorage();

  final String persistSessionKey;
  final FlutterSecureStorage _depo;

  @override
  Future<void> initialize() async {
    try {
      if (await _depo.read(key: persistSessionKey) == null) {
        final eski = await SharedPreferences.getInstance();
        final deger = eski.getString(persistSessionKey);
        if (deger != null) {
          await _depo.write(key: persistSessionKey, value: deger);
          await eski.remove(persistSessionKey);
        }
      }
    } catch (_) {
      // Taşıma başarısız olursa kullanıcı bir kez yeniden giriş yapar.
    }
  }

  @override
  Future<bool> hasAccessToken() async {
    try {
      return (await _depo.read(key: persistSessionKey)) != null;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<String?> accessToken() async {
    try {
      return await _depo.read(key: persistSessionKey);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> persistSession(String persistSessionString) async {
    try {
      await _depo.write(key: persistSessionKey, value: persistSessionString);
    } catch (_) {}
  }

  @override
  Future<void> removePersistedSession() async {
    try {
      await _depo.delete(key: persistSessionKey);
    } catch (_) {}
  }
}
