abstract class ConfigIoInterface {
  final String source;
  ConfigIoInterface({required this.source});
  Future<void> save(Map<String, dynamic> map);
  Future<Map<String, dynamic>> load();
  Future<void> clear();
}
