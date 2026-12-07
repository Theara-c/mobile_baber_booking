import 'package:uuid/uuid.dart';

const Uuid _uuid = Uuid();

String getId() {
  return _uuid.v4();
}