import 'package:flutter/material.dart';

class Wisata {
  final String nama;
  final String lokasi;
  final String kota;
  final String emoji;
  final String deskripsi;
  final Color warna;
  final double rating;
  final String jamBuka;
  final String tiketMasuk;
  final List<String> fasilitas;
  final String tipsWisata;
  final String cuaca;
  final String bahasa;
  final String imageUrl;
  final double latitude;
  final double longitude;
  final String bestTime;
  final String walikota;
  final List<String> galeri; // ← field baru

  const Wisata({
    required this.nama,
    required this.lokasi,
    required this.kota,
    required this.emoji,
    required this.deskripsi,
    required this.warna,
    this.rating = 4.5,
    this.jamBuka = '08.00 - 17.00',
    this.tiketMasuk = 'Gratis',
    this.fasilitas = const [],
    this.tipsWisata = '',
    this.cuaca = 'Tropis',
    this.bahasa = 'Indonesia',
    this.imageUrl = '',
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.bestTime = 'Sepanjang tahun',
    this.walikota = '',
    this.galeri = const [], // ← default kosong
  });
}
