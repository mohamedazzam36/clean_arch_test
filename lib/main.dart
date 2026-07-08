import 'package:clean_arch_test/clean_arch_app.dart';
import 'package:clean_arch_test/core/database/hive_services/hive_setup.dart';
import 'package:clean_arch_test/core/di/service_locator.dart';
import 'package:flutter/cupertino.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveSetup.init();
  setupServiceLocator();
  runApp(const CleanArchApp());
}
