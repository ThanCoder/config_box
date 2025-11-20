import 'dart:convert';
import 'dart:io';

import 'package:config_box/src/core/interfaces/config_io_interface.dart';

class ConfigIoFile extends ConfigIoInterface {
  final String path;
  ConfigIoFile({required this.path});
  @override
  Future<Map<String, dynamic>> load() async {
    if (!_getFile.existsSync()) return {};
    final source = await _getFile.readAsString();
    if (source.isEmpty) return {};
    return jsonDecode(source) as Map<String, dynamic>;
  }

  @override
  Future<void> save(Map<String, dynamic> map) async {
    final content = jsonEncode(map);
    await _getFile.writeAsString(content);
  }

  @override
  Future<void> clear() async {
    if (!_getFile.existsSync()) return;
    await _getFile.delete();
  }

  File get _getFile => File(path);
}
