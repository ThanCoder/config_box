abstract class ConfigIoInterface {
  Future<void> save(Map<String, dynamic> map);
  Future<Map<String, dynamic>> load();
  Future<void> clear();
}
