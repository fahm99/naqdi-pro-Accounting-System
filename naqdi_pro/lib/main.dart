import 'package:flutter/material.dart';
import 'app.dart';
import 'config/service_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initServiceLocator();
  runApp(const NaqdiProApp());
}
