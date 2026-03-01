import 'package:drift/native.dart';
import 'package:myapp/data/db/app_db.dart';

// Creates an in-memory database for testing
AppDatabase createTestDatabase() {
  final db = AppDatabase.forTesting(NativeDatabase.memory());
  return db;
}
