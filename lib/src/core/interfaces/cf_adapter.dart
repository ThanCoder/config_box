abstract class CFAdapter<T> {
  Map<String, dynamic> toMap(T value);
  T fromMap(Map<String, dynamic> map);
  int getUniqueFieldId();
  CFAdapterType get getType;
}

enum CFAdapterType { object, list }
