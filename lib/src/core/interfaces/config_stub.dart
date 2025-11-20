import 'package:config_box/src/core/interfaces/config_io_interface.dart';

class ConfigStub extends ConfigIoInterface {
  @override
  Future<void> clear() {
    // TODO: implement clear
    throw UnimplementedError();
  }

  @override
  Future<Map<String, dynamic>> load() {
    // TODO: implement load
    throw UnimplementedError();
  }

  @override
  Future<void> save(Map<String, dynamic> map) {
    // TODO: implement save
    throw UnimplementedError();
  }
}