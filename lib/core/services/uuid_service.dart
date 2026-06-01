class UuidService {
  String generate() => DateTime.now().microsecondsSinceEpoch.toString();
}
