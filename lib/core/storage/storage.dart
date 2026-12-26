import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'hive_boxes.dart';

export 'gender_adapter.dart';
export 'hive_boxes.dart';
export 'hive_initializer.dart';
export 'hive_type_ids.dart';

final appointmentBoxProvider = Provider<Box<dynamic>>(
  (ref) => Hive.box<dynamic>(HiveBoxes.appointments),
);
