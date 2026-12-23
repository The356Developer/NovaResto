import 'package:flutter/material.dart';
import 'package:novaresto/app.dart';
import 'package:novaresto/core/di/injection.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  initDependencies();
  runApp(const NovaRestoApp());
}
