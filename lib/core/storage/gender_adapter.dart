import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:smart_appointment/core/enums/gender.dart';

import 'hive_type_ids.dart';

class GenderAdapter extends TypeAdapter<Gender> {
  @override
  final int typeId = HiveTypeIds.gender;

  @override
  Gender read(BinaryReader reader) => Gender.values.byName(reader.readString());

  @override
  void write(BinaryWriter writer, Gender obj) => writer.writeString(obj.name);
}
