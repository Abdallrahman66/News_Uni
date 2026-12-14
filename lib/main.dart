import 'package:flutter/material.dart';
import 'package:news_uni/core/di/service_locator.dart';
import 'package:news_uni/core/routing/app_router.dart';
import 'package:news_uni/news_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  setupDependencies();

  runApp(NewsApp(appRouter: AppRouter()));
}
