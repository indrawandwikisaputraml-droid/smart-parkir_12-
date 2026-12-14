import 'kegagalan_parkir.dart';
import 'slot_parkir.dart';

abstract class SensorSlot {
  /// Membaca apakah [slot] terisi. Butuh waktu, dan bisa gagal.
  Future<bool> bacaTerisi(SlotParkir slot);
}

class SensorSimulasi implements SensorSlot {
  SensorSimulasi({
    this.tundaBawaan = const Duration(milliseconds: 100),
    this.tundaPerSlot = const {},
  });

  final Duration tundaBawaan;
  final Map<String, Duration> tundaPerSlot;

  @override
  Future<bool> bacaTerisi(SlotParkir slot) async {
    final tunda = tundaPerSlot[slot.kode] ?? tundaBawaan;
    await Future<void>.delayed(tunda);
    return slot.terisi;
  }
}

class SensorPalsu implements SensorSlot {
  SensorPalsu({
    this.jawaban = const {},
    this.rusak = const {},
    this.tunda = const {},
  });

  final Map<String, bool> jawaban;
  final Set<String> rusak;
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

class HasilBacaSensor {
  HasilBacaSensor({required this.kodeSlot, this.terisi, this.kegagalan});
  final String kodeSlot;
  final bool? terisi;
  final KegagalanParkir? kegagalan;
  bool get berhasil => kegagalan == null;
}
