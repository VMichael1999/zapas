import 'package:flutter/widgets.dart';

extension MotionContext on BuildContext {
  bool get reduceMotion => MediaQuery.maybeDisableAnimationsOf(this) ?? false;

  Duration motionDuration(Duration normal) =>
      reduceMotion ? Duration.zero : normal;
}
