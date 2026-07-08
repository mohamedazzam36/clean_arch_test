import 'package:hive_flutter/hive_flutter.dart';

class HiveServices {
  Box<T> getBox<T>(String boxName) {
    return Hive.box<T>(boxName);
  }

  Future<void> saveMapInBox<T>({
    required String boxName,
    required Map<dynamic, T> map,
  }) async {
    final dataBox = Hive.box<T>(boxName);
    await dataBox.putAll(map);
  }

  Future<void> saveData<T>({
    required String boxName,
    required dynamic key,
    required T value,
  }) async {
    final dataBox = Hive.box<T>(boxName);
    await dataBox.put(key, value);
  }

  T? getData<T>({required String boxName, required dynamic key, T? defaultValue}) {
    final dataBox = Hive.box<T>(boxName);
    return dataBox.get(key, defaultValue: defaultValue);
  }

  List<T> getBoxList<T>({required String boxName}) {
    final dataBox = Hive.box<T>(boxName);
    return dataBox.values.toList();
  }

  Future<void> saveBoxList<T>({required String boxName, required List<T> list}) async {
    final dataBox = Hive.box<T>(boxName);
    await dataBox.addAll(list);
  }

  Future<void> deleteData<T>({required String boxName, required dynamic key}) async {
    final dataBox = Hive.box<T>(boxName);
    await dataBox.delete(key);
  }

  Future<void> clearBox({required String boxName}) async {
    final box = Hive.box(boxName);
    await box.clear();
  }
}
