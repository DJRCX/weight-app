import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/animal_record.dart';

class AnimalRecordNotifier extends Notifier<List<AnimalRecord>> {
  @override
  List<AnimalRecord> build() {
    return [];
  }

  void addRecord(AnimalRecord record) {
    state = [...state, record];
  }

  void deleteRecord(String id) {
    state = state.where((r) => r.id != id).toList();
  }
}

final animalRecordProvider = NotifierProvider<AnimalRecordNotifier, List<AnimalRecord>>(() {
  return AnimalRecordNotifier();
});
