import 'package:config_box/src/core/interfaces/config_io_interface.dart';

class ConfigIO extends ConfigIoInterface {
  ConfigIO({required super.source});

  @override
  Future<void> clear() {
    throw UnimplementedError();
  }

  @override
  Future<Map<String, dynamic>> load() {
    throw UnimplementedError();
  }

  @override
  Future<void> save(Map<String, dynamic> map) {
    throw UnimplementedError();
  }

}
