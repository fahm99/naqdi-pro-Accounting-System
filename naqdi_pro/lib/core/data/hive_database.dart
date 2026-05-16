import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import '../constants/hive_type_ids.dart';

class HiveDatabase {
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;
    final dir = await getApplicationDocumentsDirectory();
    await Hive.initFlutter(dir.path);
    _initialized = true;
  }

  static Future<Box<T>> openBox<T>(String name) async {
    if (!_initialized) await init();
    return await Hive.openBox<T>(name);
  }

  static Future<Box<dynamic>> openGenericBox(String name) async {
    if (!_initialized) await init();
    return await Hive.openBox(name);
  }

  static Future<Box<String>> openAuthBox() async {
    return await openBox<String>(HiveBoxNames.auth);
  }

  static Future<void> closeAll() async {
    await Hive.close();
  }

  static Future<void> deleteAll() async {
    final boxes = [
      HiveBoxNames.users,
      HiveBoxNames.products,
      HiveBoxNames.customers,
      HiveBoxNames.sales,
      HiveBoxNames.purchases,
      HiveBoxNames.bonds,
      HiveBoxNames.transfers,
      HiveBoxNames.damaged,
      HiveBoxNames.expenses,
      HiveBoxNames.accounts,
      HiveBoxNames.journal,
      HiveBoxNames.auth,
      HiveBoxNames.settings,
    ];
    for (final name in boxes) {
      if (Hive.isBoxOpen(name)) {
        await Hive.deleteBoxFromDisk(name);
      }
    }
  }
}
