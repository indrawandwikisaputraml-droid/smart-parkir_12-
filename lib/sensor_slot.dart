import 'kegagalan_parkir.dart';
import 'slot_parkir.dart';

/// Kontrak sensor keterisian slot.
///
/// `SistemParkir` hanya mengenal kontrak ini, bukan sensor tertentu. Jadi
/// sensor asli, simulasi, atau palsu (untuk uji) bisa saling menggantikan.
abstract class SensorSlot {
  /// Membaca apakah [slot] terisi. Butuh waktu, dan bisa gagal.
  Future<bool> bacaTerisi(SlotParkir slot);
}

/// Sensor simulasi: menunggu sebentar, lalu menjawab keadaan slot sebenarnya.
class SensorSimulasi implements SensorSlot {
  /// Membuat sensor dengan waktu jawab [tundaBawaan].
  ///
  /// Slot tertentu boleh dibuat lebih lambat lewat [tundaPerSlot]
  /// (kunci: kode slot).
  SensorSimulasi({
    this.tundaBawaan = const Duration(milliseconds: 100),
    this.tundaPerSlot = const {},
  });

  /// Waktu jawab untuk slot yang tidak ada di [tundaPerSlot].
  final Duration tundaBawaan;

  /// Waktu jawab khusus per kode slot.
  final Map<String, Duration> tundaPerSlot;

  @override
  Future<bool> bacaTerisi(SlotParkir slot) async {
    final tunda = tundaPerSlot[slot.kode] ?? tundaBawaan;
    await Future<void>.delayed(tunda);
    return slot.terisi;
  }
}

/// Sensor palsu untuk pengujian: jawabannya kita tentukan sendiri.
class SensorPalsu implements SensorSlot {
  /// Membuat sensor palsu.
  ///
  /// [jawaban]: status terisi per kode slot (bawaan `false`).
  /// [rusak]: kode slot yang sensornya rusak.
  /// [tunda]: waktu jawab per kode slot (bawaan langsung menjawab).
  SensorPalsu({
    this.jawaban = const {},
    this.rusak = const {},
    this.tunda = const {},
  });

  /// Status terisi per kode slot.
  final Map<String, bool> jawaban;

  /// Kode slot yang sensornya rusak.
  final Set<String> rusak;

  /// Waktu jawab per kode slot.
  final Map<String, Duration> tunda;

  @override
  Future<bool> bacaTerisi(SlotParkir slot) async {
    final jeda = tunda[slot.kode];
    if (jeda != null) {
      await Future<void>.delayed(jeda);
    }
    if (rusak.contains(slot.kode)) {
      throw SensorGagal(kodeSlot: slot.kode, penyebab: 'sensor rusak');
    }
    return jawaban[slot.kode] ?? false;
  }
}

/// Hasil membaca sensor satu slot: berhasil (ada [terisi]) atau gagal
/// (ada [kegagalan]).
class HasilBacaSensor {
  /// Membuat hasil untuk [kodeSlot].
  HasilBacaSensor({required this.kodeSlot, this.terisi, this.kegagalan});

  /// Kode slot yang dibaca.
  final String kodeSlot;

  /// Status terisi menurut sensor; `null` jika pembacaan gagal.
  final bool? terisi;

  /// Penyebab gagal; `null` jika pembacaan berhasil.
  final KegagalanParkir? kegagalan;

  /// Apakah pembacaan berhasil.
  bool get berhasil => kegagalan == null;
}
