import 'kegagalan_parkir.dart';
import 'slot_parkir.dart';

abstract class SensorSlot {
  Future<bool> bacaTerisi(SlotParkir slot);
}

class SensorSimulasi implements SensorSlot {
  SensorSimulasi({this.penundaan = const Duration(milliseconds: 100)});

  final Duration penundaan;

  @override
  Future<bool> bacaTerisi(SlotParkir slot) async {
    await Future<void>.delayed(penundaan);
    return slot.terisi;
  }
}

class SensorPalsu implements SensorSlot {
  SensorPalsu({
    this.jawaban = false,
    this.rusak = false,
    this.penundaan = Duration.zero,
  });

  final bool jawaban;
  final bool rusak;
  final Duration penundaan;

  @override
  Future<bool> bacaTerisi(SlotParkir slot) async {
    await Future<void>.delayed(penundaan);
    if (rusak) {
      throw SensorGagal(kodeSlot: slot.kode, penyebab: 'sensor rusak');
    }
    return jawaban;
  }
}

class HasilBacaSensor {
  const HasilBacaSensor.sukses({required this.kodeSlot, required this.terisi})
      : galat = null;
  const HasilBacaSensor.gagal({required this.kodeSlot, required this.galat})
      : terisi = null;

  final String kodeSlot;
  final bool? terisi;
  final String? galat;
  bool get berhasil => galat == null;
}
