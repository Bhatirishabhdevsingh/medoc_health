import 'package:flutter/material.dart';

class R {
  static bool isDesktop(BuildContext c) => MediaQuery.of(c).size.width > 900;
}
