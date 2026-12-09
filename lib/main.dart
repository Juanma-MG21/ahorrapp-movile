import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:firebase_core/firebase_core.dart';
import 'services/quick_actions_service.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb) await Firebase.initializeApp();
  await initializeDateFormatting('es_CO', null);
  await initializeDateFormatting('es_ES', null);
  await QuickActionsService.initialize();
  runApp(const AhorrApp());
}