import 'package:hive/hive.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final int age;

  UserModel({required this.name, required this.age});

  // optional but handy
  @override
  String toString() => 'UserModel(name: $name, age: $age)';
}