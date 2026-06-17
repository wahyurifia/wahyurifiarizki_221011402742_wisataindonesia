import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/wisata_model.dart';
import '../data/wisata_data_dummy.dart';

class WisataService {
  static const _kunciData = 'wisata_data_v3';
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    if (!_prefs!.containsKey(_kunciData)) {
      await _simpanKeStorage(defaultWisataData);
    }
  }

  static List<Wisata> getAll() {
    final raw = _prefs?.getString(_kunciData);
    if (raw == null) return [];
    final List<dynamic> decoded = jsonDecode(raw);
    return decoded.map((item) => _fromMap(item)).toList();
  }

  static List<String> getKota() {
    return getAll().map((w) => w.kota).toSet().toList();
  }

  static Future<void> tambah(Wisata wisata) async {
    final list = _toMapList();
    list.add(_toMap(wisata));
    await _simpanKeStorage(list);
  }

  static Future<void> hapus(int index) async {
    final list = _toMapList();
    list.removeAt(index);
    await _simpanKeStorage(list);
  }

  static Future<void> edit(int index, Wisata wisataBaru) async {
    final list = _toMapList();
    list[index] = _toMap(wisataBaru);
    await _simpanKeStorage(list);
  }

  static Future<void> reset() async {
    await _simpanKeStorage(defaultWisataData);
  }

  static List<Map<String, dynamic>> _toMapList() {
    final raw = _prefs?.getString(_kunciData);
    if (raw == null) return [];
    final List<dynamic> decoded = jsonDecode(raw);
    return decoded.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  static Future<void> _simpanKeStorage(List<Map<String, dynamic>> list) async {
    await _prefs?.setString(_kunciData, jsonEncode(list));
  }

  static Wisata _fromMap(Map<String, dynamic> map) {
    return Wisata(
      nama: map['nama'] ?? '',
      lokasi: map['lokasi'] ?? '',
      kota: map['kota'] ?? '',
      emoji: map['emoji'] ?? '📍',
      deskripsi: map['deskripsi'] ?? '',
      warna: Color(map['warna'] ?? 0xFF0077B6),
      rating: (map['rating'] ?? 4.5).toDouble(),
      jamBuka: map['jamBuka'] ?? '08.00 - 17.00',
      tiketMasuk: map['tiketMasuk'] ?? 'Gratis',
      fasilitas: List<String>.from(map['fasilitas'] ?? []),
      tipsWisata: map['tipsWisata'] ?? '',
      cuaca: map['cuaca'] ?? 'Tropis',
      bahasa: map['bahasa'] ?? 'Indonesia',
      imageUrl: map['imageUrl'] ?? '',
      latitude: (map['latitude'] ?? 0.0).toDouble(),
      longitude: (map['longitude'] ?? 0.0).toDouble(),
      bestTime: map['bestTime'] ?? 'Sepanjang tahun',
      walikota: map['walikota'] ?? '',
      galeri: List<String>.from(map['galeri'] ?? []), // ← baru
    );
  }

  static Map<String, dynamic> _toMap(Wisata w) {
    return {
      'nama': w.nama,
      'lokasi': w.lokasi,
      'kota': w.kota,
      'emoji': w.emoji,
      'deskripsi': w.deskripsi,
      'warna': w.warna.value,
      'rating': w.rating,
      'jamBuka': w.jamBuka,
      'tiketMasuk': w.tiketMasuk,
      'fasilitas': w.fasilitas,
      'tipsWisata': w.tipsWisata,
      'cuaca': w.cuaca,
      'bahasa': w.bahasa,
      'imageUrl': w.imageUrl,
      'latitude': w.latitude,
      'longitude': w.longitude,
      'bestTime': w.bestTime,
      'walikota': w.walikota,
      'galeri': w.galeri, // ← baru
    };
  }
}
