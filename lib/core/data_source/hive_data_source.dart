import 'package:flutter_application_1/features/home/models/user_model.dart';
import 'package:hive_flutter/hive_flutter.dart';   // gives Hive + Box + adapters

class HiveDataSource {
  // Typed getter — same reasoning as your Note source: lazy, safe to construct early.
  Box<UserModel> get _box => Hive.box<UserModel>('myBox');

  static const _key = 'user';

  // 1: Create / Save  (put overwrites, so it's also "save")
  Future<void> create(UserModel user) async {
    await _box.put(_key, user);
  }

  // 2: Read  — returns null if nothing saved yet, or the stored UserModel
  UserModel? read() => _box.get(_key);

  // 3: Update  — same as create in Hive; put replaces the value at that key
  Future<void> update(UserModel user) async {
    await _box.put(_key, user);
  }

  // 4: Delete
  Future<void> delete() async {
    await _box.delete(_key);
  }
}