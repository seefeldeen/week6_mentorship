import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

class CacheManager {
  static Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    Hive.init(dir.path);
    await Hive.openBox('movies');
  }

  static Box get _box => Hive.box('movies');

  static Future<void> saveMovies(int page, List<Map<String, dynamic>> data) async {
    await _box.put('page_$page', data);
  }

  static List<Map<String, dynamic>>? getMovies(int page) {
    final data = _box.get('page_$page');
    if (data != null) {
      return List<Map<String, dynamic>>.from(data);
    }
    return null;
  }
}
