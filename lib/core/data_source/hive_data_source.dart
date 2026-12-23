import 'package:hive_flutter/adapters.dart';
// this is the class that will points to myBox in the main.dart

class HiveDataSource {
  final Box _box = Hive.box('myBox');
  // CRUD operations

  // 1: Create
  Future<void> create(String newName) async {
    await _box.put('name', newName); // put is to save data
  }

  // 2: Read
  String read() {
    return _box.get('name');
  }

  // 3: Delete
  Future<void> delete() async {
    await _box.delete('name');
  }

  // 4: Update
  Future<void> update(String updatedName) async {
    await _box.put('name', updatedName);
  }
}
